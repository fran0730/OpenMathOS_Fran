#!/usr/bin/env python3
"""Fail if any plain-text file of the repository has a line over 80 cols.

The rule (see README): every plain-text file keeps its lines at most 80
characters long.  PDFs and other binaries are skipped.
"""
import subprocess
import sys

MAX = 80


def files():
    out = subprocess.run(
        ["git", "ls-files", "--cached", "--others", "--exclude-standard"],
        capture_output=True, text=True, check=True).stdout
    return [f for f in out.splitlines() if f and not f.endswith(".pdf")]


def main():
    bad = []
    for name in files():
        try:
            with open(name, encoding="utf-8") as fh:
                for i, line in enumerate(fh, 1):
                    line = line.rstrip("\n")
                    if len(line) > MAX:
                        bad.append(f"{name}:{i} ({len(line)} cols)")
        except (UnicodeDecodeError, IsADirectoryError, FileNotFoundError):
            continue
    if bad:
        print("\n".join(bad))
        print(f"linecheck: FAILED ({len(bad)} lines over {MAX} columns)")
        return 1
    print(f"linecheck: OK (all lines <= {MAX} columns)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
