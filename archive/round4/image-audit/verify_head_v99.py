#!/usr/bin/env python3
"""Re-run full HEAD check on all 149 proposed_image_url in remap_list_pilot.json v1.1.
Purpose: verify REVIEW v101 Task 1 claim -> 141x200 / 8x404 (not 142/7).
Read-only: only does HTTP HEAD, writes result to scratch txt."""
import json, sys, urllib.request, urllib.error, os
from concurrent.futures import ThreadPoolExecutor, as_completed

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "remap_list_pilot.json")
OUT = os.path.join(HERE, "verify_head_v99_result.txt")

d = json.load(open(SRC, encoding="utf-8"))
remaps = d["remaps"]
assert len(remaps) == 149, len(remaps)

def head(url):
    req = urllib.request.Request(url, method="HEAD", headers={"User-Agent": "Mozilla/5.0"})
    try:
        with urllib.request.urlopen(req, timeout=25) as r:
            return r.status
    except urllib.error.HTTPError as e:
        return e.code
    except Exception as e:
        return "ERR:" + type(e).__name__ + ":" + str(e)[:60]

# unique urls to avoid redundant requests, keep mapping
urls = [r["proposed_image_url"] for r in remaps]
uniq = sorted(set(urls))
res = {}
with ThreadPoolExecutor(max_workers=12) as ex:
    fut = {ex.submit(head, u): u for u in uniq}
    for f in as_completed(fut):
        res[fut[f]] = f.result()

stat = {}
non200 = []
for r in remaps:
    u = r["proposed_image_url"]
    code = res[u]
    stat[code] = stat.get(code, 0) + 1
    if code != 200:
        non200.append((r["idx"], r["slug"], r["step"], r["true_step"], u.rsplit("/",1)[-1], code, r["fix_type"]))

lines = []
lines.append("HEAD check on %d proposed_image_url (v1.1 JSON), %d unique targets" % (len(remaps), len(uniq)))
lines.append("STAT: " + repr(stat))
lines.append("NON-200 count: %d" % len(non200))
lines.append("-"*80)
for row in non200:
    lines.append("idx=%s slug=%s step%s->true%s target=%s code=%s fix_type=%s" % row)
lines.append("-"*80)
p200 = stat.get(200,0)
lines.append("RESULT: %d x 200 / %d x non-200 (expected per REVIEW v101: 141 x 200 / 8 x 404)" % (p200, len(remaps)-p200))
out = "\n".join(lines)
print(out)
open(OUT, "w", encoding="utf-8").write(out)
