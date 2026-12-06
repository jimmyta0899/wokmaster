#!/usr/bin/env python3
"""Reproduce full-61-batch remap candidate scale under 4 counting rules (REVIEW v101 Task 2).
Read-only scan of archive/round4/image-audit/batch*_*.md sub-books.
Rule: verdict in {不符,存疑} (or broad: +mismatch/unsure) AND parse "true step K" from 实为列 AND K != current step.
四条口径:
  strict  = Chinese verdicts only + "第N" only
  broad   = all verdicts (incl. mismatch/unsure) + "第N"/"sN"/bare-number
  broadobs= broad + observation-column "实为第N步" OR match
  nokcond = broad but WITHOUT K!=step condition
Also report per-31-40-segment broad count (expect ~259) and unparseable mismatch/unsure rows by batch."""
import glob, re, collections, os

HERE = os.path.dirname(os.path.abspath(__file__))
D = HERE
files = sorted(glob.glob(os.path.join(D, "batch*_*.md")))
# exclude non-subbook helpers
files = [f for f in files if re.search(r'batch\d+_\d+\.md$', f)]

VERDICT_STRICT = {"不符", "存疑"}
VERDICT_BROAD = {"不符", "存疑", "mismatch", "unsure"}

def batch_no(fn):
    m = re.search(r'batch(\d+)_\d+\.md$', fn)
    return int(m.group(1)) if m else -1

def parse_k(s, broad):
    """Return list of candidate true-step ints from 实为 cell, or [].
    strict: only 第N / 实为第N
    broad: 第N, 实为第N, sN, 实为sN, bare integer, N（...）, N/M"""
    if not s or s in ("—", "-", "", "—"):
        return []
    out = []
    # '第A/B步' or 'A/B' -> take first number (disambiguation: first digit)
    m = re.search(r'第?\s*(\d+)\s*/\s*(\d+)\s*步?', s)
    if m:
        out.append(int(m.group(1)))
        return out
    # 第N / 实为第N
    for mm in re.finditer(r'(?:实为)?第\s*(\d+)\s*步?', s):
        out.append(int(mm.group(1)))
    if out:
        return sorted(set(out))
    if broad:
        # sN / 实为sN
        for mm in re.finditer(r'(?:实为)?\bs\s*(\d+)\b', s):
            out.append(int(mm.group(1)))
        # bare number at start, e.g. '1', '3', '4（配料切片）', '7（下青菜）'
        mm = re.match(r'\s*(\d+)\b', s)
        if mm:
            out.append(int(mm.group(1)))
    return sorted(set(out))

counts = collections.Counter()
seg_broad = collections.Counter()
unparseable = collections.Counter()   # batch -> count of broad-verdict rows with no K
per_batch = collections.defaultdict(collections.Counter)

for f in files:
    bn = batch_no(f)
    for ln in open(f, encoding="utf-8"):
        if not ln.startswith("|"):
            continue
        c = [x.strip() for x in ln.strip().strip("|").split("|")]
        if len(c) < 7 or not c[0].isdigit() or not c[2].isdigit():
            continue
        step = int(c[2])
        verdict = c[5]
        shiwei = c[6]
        in_strict = verdict in VERDICT_STRICT
        in_broad = verdict in VERDICT_BROAD
        k_strict = parse_k(shiwei, broad=False)
        k_broad = parse_k(shiwei, broad=True)
        # strict
        if in_strict and any(k != step for k in k_strict):
            counts["strict"] += 1; per_batch[bn]["strict"] += 1
        # broad
        if in_broad and any(k != step for k in k_broad):
            counts["broad"] += 1; per_batch[bn]["broad"] += 1
            if 31 <= bn <= 40:
                seg_broad[bn] += 1
        # broadobs: broad match OR observation-column text "实为第N步" present (even if vague column)
        obs = bool(re.search(r'实为第\s*\d+\s*步', shiwei))
        if in_broad and (any(k != step for k in k_broad) or (obs and k_broad and any(k != step for k in k_broad))):
            counts["broadobs_dupcheck"] += 1
        # nokcond: broad verdict + any K parsed, regardless of K!=step
        if in_broad and k_broad:
            counts["nokcond"] += 1
        # unparseable broad-verdict rows
        if in_broad and not k_broad:
            unparseable[bn] += 1

print("subbook files:", len(files))
print("COUNTS:", dict(counts))
print("31-40 seg broad total:", sum(seg_broad.values()), dict(sorted(seg_broad.items())))
print("unparseable broad-verdict rows: total", sum(unparseable.values()))
print("  by batch:", dict(sorted(unparseable.items())))
