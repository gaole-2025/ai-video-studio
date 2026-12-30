#!/usr/bin/env python3
"""
跨端素材同步脚本（Windows / macOS 通用，零第三方依赖）。
读取项目目录下的 media_manifest.json，自动拉取 status == "active" 的过审素材到本地对应路径，
自动跳过 status == "dropped" / "archived_unused" 的废弃素材，并执行字节数与 SHA256 校验。

用法：
  python3 scripts/sync_media.py projects/01_母亲天堂                # 仅拉取正片过审视频（Mac 剪映剪辑默认）
  python3 scripts/sync_media.py projects/01_母亲天堂 --all          # 同时拉取锁定静态资产图
  python3 scripts/sync_media.py projects/01_母亲天堂 --verify       # 仅校验本地已有文件完整性，不下载
"""

import argparse
import hashlib
import json
import sys
import urllib.request
from pathlib import Path


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest().lower()


def download_file(url: str, dest: Path) -> None:
    dest.parent.mkdir(parents=True, exist_ok=True)
    tmp = dest.with_suffix(dest.suffix + ".part")
    req = urllib.request.Request(
        url,
        headers={"User-Agent": "ai-video-studio-sync/1.0"},
    )
    with urllib.request.urlopen(req, timeout=120) as resp, tmp.open("wb") as out:
        total = int(resp.headers.get("Content-Length") or 0)
        done = 0
        while True:
            chunk = resp.read(1024 * 512)
            if not chunk:
                break
            out.write(chunk)
            done += len(chunk)
            if total > 0:
                pct = done * 100 // total
                print(f"\r    downloading... {pct:3d}% ({done // 1024 // 1024}MB/{total // 1024 // 1024}MB)", end="", flush=True)
        print()
    tmp.replace(dest)


def sync_items(project_dir: Path, items: list, verify_only: bool, force: bool) -> tuple[int, int, int]:
    ok_count = 0
    skip_count = 0
    fail_count = 0
    for item in items:
        item_id = item.get("id", "unknown")
        status = item.get("status", "active")
        if status != "active":
            print(f"[SKIP:{status}] {item_id} - {item.get('reason', '非启用素材')}")
            skip_count += 1
            continue

        rel_path = item["local_path"]
        dest = project_dir / Path(rel_path)
        expected_sha = (item.get("sha256") or "").lower()
        expected_bytes = item.get("bytes")
        url = item.get("url")

        if dest.exists() and not force:
            size_ok = (expected_bytes is None) or (dest.stat().st_size == expected_bytes)
            sha_ok = (not expected_sha) or (sha256_file(dest) == expected_sha)
            if size_ok and sha_ok:
                print(f"[OK] {item_id} -> {dest}")
                ok_count += 1
                continue
            if verify_only:
                print(f"[MISMATCH] {item_id} -> {dest} (校验不通过)")
                fail_count += 1
                continue

        if verify_only:
            print(f"[MISSING] {item_id} -> {dest}")
            fail_count += 1
            continue

        if not url:
            print(f"[ERROR] {item_id} 缺少下载 url（可用 libtv nodeKey={item.get('node_key')} 补拉）")
            fail_count += 1
            continue

        print(f"[FETCH] {item_id} -> {dest}")
        try:
            download_file(url, dest)
            actual_sha = sha256_file(dest)
            if expected_sha and actual_sha != expected_sha:
                print(f"    [WARN] SHA256 不一致: expected={expected_sha[:12]} actual={actual_sha[:12]}")
                fail_count += 1
            else:
                print(f"    [VERIFIED] {dest.stat().st_size} bytes, sha256={actual_sha[:12]}...")
                ok_count += 1
        except Exception as e:
            print(f"    [FAIL] {item_id}: {e}")
            fail_count += 1
    return ok_count, skip_count, fail_count


def main() -> int:
    parser = argparse.ArgumentParser(description="同步项目过审音视频/锁定资产到本地")
    parser.add_argument("project_dir", help="项目目录路径，例如 projects/01_母亲天堂")
    parser.add_argument("--all", action="store_true", help="除视频外，同步拉取锁定静态资产图")
    parser.add_argument("--verify", action="store_true", help="仅校验本地文件是否齐备，不触发下载")
    parser.add_argument("--force", action="store_true", help="忽略本地已有文件强制重下")
    args = parser.parse_args()

    project_dir = Path(args.project_dir).resolve()
    manifest_path = project_dir / "media_manifest.json"
    if not manifest_path.exists():
        print(f"未找到清单文件：{manifest_path}", file=sys.stderr)
        return 1

    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    print(f"=== 项目：{manifest.get('project_name')} | 剪辑序：{manifest.get('final_cut_order')} ===")

    v_ok, v_skip, v_fail = sync_items(project_dir, manifest.get("videos", []), args.verify, args.force)
    i_ok = i_skip = i_fail = 0
    if args.all:
        print("\n--- 同步锁定静态资产图 ---")
        i_ok, i_skip, i_fail = sync_items(project_dir, manifest.get("images", []), args.verify, args.force)

    total_fail = v_fail + i_fail
    print(f"\n=== 完成汇总：就绪 {v_ok + i_ok} | 跳过废弃/未用 {v_skip + i_skip} | 失败 {total_fail} ===")
    return 0 if total_fail == 0 else 2


if __name__ == "__main__":
    raise SystemExit(main())
