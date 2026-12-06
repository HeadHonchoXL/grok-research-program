#!/usr/bin/env python3
"""Move the unchecked backlog line for issue #N to the top of the open list.
Usage: bump-look-at.py <issue> [backlog_path]"""
import re, sys
issue = sys.argv[1].lstrip('#')
path = sys.argv[2] if len(sys.argv) > 2 else 'build/BACKLOG.md'
text = open(path).read()
lines = text.split('\n')
pat = re.compile(r'\(from issue #' + re.escape(issue) + r'[:)\s]')
idx = next((i for i, l in enumerate(lines) if l.startswith('- [ ]') and pat.search(l)), None)
if idx is None:
    print(f'bump-look-at: no unchecked backlog line for issue #{issue}')
    sys.exit(2)
first = next(i for i, l in enumerate(lines) if l.startswith('- [ ]'))
line = lines[idx]
if idx == first:
    print(f'bump-look-at: issue #{issue} line already at top of open list')
    print(line)
    sys.exit(0)
del lines[idx]
if idx < len(lines) and lines[idx] == '' and idx > 0 and lines[idx-1] == '':
    del lines[idx]
lines[first:first] = [line, '']
open(path, 'w').write('\n'.join(lines))
print(f'bump-look-at: moved issue #{issue} line from line {idx+1} to line {first+1}')
print(line)
