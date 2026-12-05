#!/usr/bin/env python3
"""Print the contents of the first ```bash test fenced block in a claim file (or stdin with '-')."""
import sys
src = sys.argv[1] if len(sys.argv) > 1 else "-"
text = sys.stdin.read() if src == "-" else open(src, encoding="utf-8").read()
out, inside = [], False
for line in text.replace("\r\n", "\n").split("\n"):
    s = line.strip()
    if not inside and s.startswith("```bash") and "test" in s[7:]:
        inside = True
        continue
    if inside and s.startswith("```"):
        break
    if inside:
        out.append(line)
print("\n".join(out))
