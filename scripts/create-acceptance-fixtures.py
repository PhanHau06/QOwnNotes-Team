#!/usr/bin/env python3
"""Create known-input notes for manual acceptance, not automated GUI results."""
import argparse
import json
from pathlib import Path

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("output", type=Path, help="new output directory (must not exist)")
args = parser.parse_args()
cases = [
    ("QA-200-words.md", " ".join(["word"] * 200), 999, 200, 1, "~1 min", "~4 min"),
    ("QA-201-words.md", " ".join(["word"] * 201), 1004, 201, 1, "~2 min", "~5 min"),
    ("QA-Unicode.md", "xin chào Việt Nam 😀", 19, 5, 1, "<1 min", "<1 min"),
    ("QA-Whitespace.md", "one  two\tthree\n", 15, 3, 2, "<1 min", "<1 min"),
    ("QA-20000-words.md", " ".join(["word"] * 20000), 99999, 20000, 1, "~100 min", "~400 min"),
]
args.output.mkdir(parents=True, exist_ok=False)
notes = args.output / "notes"
notes.mkdir()
manifest = []
for name, content, chars, words, lines, speed200, speed50 in cases:
    # Fixed expected values above guard against accidental fixture changes.
    assert (len(content), len(content.split()), content.count("\n") + 1) == (chars, words, lines)
    (notes / name).write_bytes(content.encode("utf-8"))
    manifest.append(dict(file=name, characters=chars, words=words, lines=lines,
                         reading_at_200=speed200, reading_at_50=speed50))
(args.output / "expected.json").write_text(
    json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
print(f"Created {len(cases)} fixtures in {notes}")
print("Expected values describe the input. No application tests have run.")
