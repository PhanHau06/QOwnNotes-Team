#!/usr/bin/env python3
"""Record or compare file contents and symlink targets in the test note folder."""
import argparse
import hashlib
import json
import os
from pathlib import Path

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("mode", choices=["snapshot", "check"])
parser.add_argument("notes", type=Path)
parser.add_argument("manifest", type=Path)
args = parser.parse_args()
if not args.notes.is_dir():
    parser.error("Test note directory does not exist")
entries = {}
for path in sorted(args.notes.rglob("*")):
    name = path.relative_to(args.notes).as_posix()
    if path.is_symlink():
        entries[name] = {"symlink": os.readlink(path)}
    elif path.is_file():
        digest = hashlib.sha256()
        with path.open("rb") as stream:
            for chunk in iter(lambda: stream.read(1024 * 1024), b""):
                digest.update(chunk)
        entries[name] = {"sha256": digest.hexdigest()}
if args.mode == "snapshot":
    with args.manifest.open("x", encoding="utf-8") as stream:
        json.dump(entries, stream, ensure_ascii=False, indent=2)
    print(f"SNAPSHOT: {len(entries)} files/links")
else:
    before = json.loads(args.manifest.read_text(encoding="utf-8"))
    changed = sorted(name for name in before.keys() | entries.keys()
                     if before.get(name) != entries.get(name))
    if changed:
        print("DATA CHECK FAILED: " + ", ".join(changed))
        raise SystemExit(1)
    print(f"DATA_UNCHANGED: {len(entries)} files/links")
