#!/usr/bin/env python3
"""Batch audit pipeline for WokMaster recipe step images.

Reads Supabase PostgREST anonymously, downloads step images, writes a worksheet.

Usage:
    python audit_pipeline.py --offset 0 --limit 20

Credentials are read at runtime from holia_import/_sb_defines.json and are never
printed or written to any output file.
"""

from __future__ import annotations

import argparse
import json
import ssl
import urllib.error
import urllib.parse
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
DEFINES = ROOT / "holia_import" / "_sb_defines.json"
IMG_DIR = HERE / "img"
STEP_BASE = "https://jimmyta0899.github.io/wokmaster-steps/steps"

# Bypass any system proxy (the environment has a broken proxy configured).
OPENER = urllib.request.build_opener(urllib.request.ProxyHandler({}))


def load_defines() -> tuple[str, str]:
    with DEFINES.open("r", encoding="utf-8") as fh:
        data = json.load(fh)
    url = str(data["SUPABASE_URL"]).rstrip("/")
    key = str(data["SUPABASE_ANON_KEY"])
    if not url or not key:
        raise RuntimeError("SUPABASE_URL / SUPABASE_ANON_KEY missing")
    return url, key


def get_json(url: str, key: str) -> list[dict]:
    req = urllib.request.Request(
        url,
        headers={
            "apikey": key,
            "Authorization": f"Bearer {key}",
            "Accept": "application/json",
        },
    )
    with OPENER.open(req, timeout=60) as resp:
        return json.loads(resp.read().decode("utf-8"))


def fetch_recipes(url: str, key: str, offset: int, limit: int) -> list[dict]:
    params = {
        "select": "slug,title,recipe_steps(step_number,instruction,image_url)",
        "status": "eq.published",
        "order": "slug.asc",
        "offset": str(offset),
        "limit": str(limit),
    }
    endpoint = f"{url}/rest/v1/recipes?{urllib.parse.urlencode(params)}"
    return get_json(endpoint, key)


def fetch_calibration(url: str, key: str, title_pattern: str) -> list[dict]:
    params = {
        "select": "slug,title,recipe_steps(step_number,instruction,image_url)",
        "status": "eq.published",
        "title": f"ilike.*{title_pattern}*",
        "limit": "10",
    }
    endpoint = f"{url}/rest/v1/recipes?{urllib.parse.urlencode(params)}"
    return get_json(endpoint, key)


def download_image(image_url: str, dest: Path) -> tuple[bool, str]:
    if not image_url:
        return False, "no image_url"
    try:
        req = urllib.request.Request(
            image_url,
            headers={"User-Agent": "Mozilla/5.0 (wokmaster-image-audit)"},
        )
        with OPENER.open(req, timeout=60) as resp:
            content_type = resp.headers.get("Content-Type", "")
            payload = resp.read()
        if len(payload) < 512:
            return False, f"too small: {len(payload)} bytes"
        if "image" not in content_type.lower() and not payload[:3] == b"\xff\xd8\xff":
            return False, f"not an image (Content-Type={content_type})"
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_bytes(payload)
        return True, ""
    except Exception as exc:  # noqa: BLE001 - report the exact failure, never guess
        return False, f"{type(exc).__name__}: {exc}"


def build_worksheet(offset: int, limit: int) -> Path:
    url, key = load_defines()
    IMG_DIR.mkdir(parents=True, exist_ok=True)
    recipes_raw = fetch_recipes(url, key, offset, limit)
    recipes_out = []
    downloaded = 0
    unavailable = 0
    for recipe in recipes_raw:
        slug = str(recipe.get("slug") or "")
        title = str(recipe.get("title") or "")
        steps_raw = recipe.get("recipe_steps") or []
        if isinstance(steps_raw, dict):
            steps_raw = [steps_raw]
        steps_raw.sort(key=lambda s: s.get("step_number") or 0)
        steps_out = []
        for step in steps_raw:
            step_no = step.get("step_number")
            db_url = str(step.get("image_url") or "").strip()
            derived_url = f"{STEP_BASE}/{slug}/s{step_no}.jpg" if step_no else ""
            local_path = ""
            error = ""
            status = "unavailable"
            candidates = [db_url, derived_url] if db_url else [derived_url]
            for idx, candidate in enumerate(candidates):
                name = f"{slug}__s{step_no}.jpg" if step_no else f"{slug}__unknown.jpg"
                dest = IMG_DIR / name
                ok, err = download_image(candidate, dest)
                if ok:
                    status = "ok"
                    local_path = str(dest)
                    break
                error = err if idx == 0 else f"{error} | {err}"
            if status == "ok":
                downloaded += 1
            else:
                unavailable += 1
            steps_out.append(
                {
                    "step_number": step_no,
                    "instruction": str(step.get("instruction") or ""),
                    "image_url": db_url,
                    "derived_url": derived_url,
                    "image_local_path": local_path,
                    "image_status": status,
                    "download_error": error,
                }
            )
        recipes_out.append(
            {"slug": slug, "title": title, "steps": steps_out}
        )
    worksheet = {
        "offset": offset,
        "limit": limit,
        "generated_at": datetime.now(timezone.utc).isoformat(),
        "source": f"{url}/rest/v1/recipes",
        "stats": {
            "recipes": len(recipes_out),
            "steps": downloaded + unavailable,
            "images_ok": downloaded,
            "images_unavailable": unavailable,
        },
        "recipes": recipes_out,
    }
    out_path = HERE / f"worksheet_{offset}.json"
    out_path.write_text(
        json.dumps(worksheet, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    print(
        f"worksheet={out_path} recipes={len(recipes_out)} "
        f"steps={downloaded + unavailable} ok={downloaded} unavailable={unavailable}"
    )
    return out_path


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--offset", type=int, default=0)
    parser.add_argument("--limit", type=int, default=20)
    args = parser.parse_args()
    build_worksheet(args.offset, args.limit)


if __name__ == "__main__":
    main()
