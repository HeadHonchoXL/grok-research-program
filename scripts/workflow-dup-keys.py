#!/usr/bin/env python3
"""Parse every .github/workflows/*.yml with a strict loader that rejects duplicate keys.
Prints one line per duplicate (file:line key) and a total; exits 1 if any duplicates.
Also writes the result to $GITHUB_STEP_SUMMARY when set."""
import glob, os, sys
import yaml

dups = []

class StrictLoader(yaml.SafeLoader):
    pass

def construct_mapping(loader, node, deep=False):
    seen = {}
    for key_node, _ in node.value:
        key = loader.construct_object(key_node, deep=deep)
        if key in seen:
            dups.append((loader.name, key_node.start_mark.line + 1, key, seen[key]))
        else:
            seen[key] = key_node.start_mark.line + 1
    return yaml.SafeLoader.construct_mapping(loader, node, deep)

StrictLoader.add_constructor(yaml.resolver.BaseResolver.DEFAULT_MAPPING_TAG, construct_mapping)

root = sys.argv[1] if len(sys.argv) > 1 else "."
files = sorted(glob.glob(os.path.join(root, ".github/workflows/*.yml")) + glob.glob(os.path.join(root, ".github/workflows/*.yaml")))
parse_errors = []
for f in files:
    with open(f) as fh:
        loader = StrictLoader(fh)
        loader.name = os.path.relpath(f, root)
        try:
            loader.get_single_data()
        except yaml.YAMLError as e:
            parse_errors.append((loader.name, str(e).splitlines()[0]))
        finally:
            loader.dispose()

lines = [f"workflow files checked: {len(files)}"]
for name, line, key, first in dups:
    lines.append(f"DUPLICATE {name}:{line} key '{key}' (first at line {first})")
for name, err in parse_errors:
    lines.append(f"PARSE ERROR {name}: {err}")
lines.append(f"duplicates: {len(dups)}")
lines.append(f"parse errors: {len(parse_errors)}")
print("\n".join(lines))
summary = os.environ.get("GITHUB_STEP_SUMMARY")
if summary:
    with open(summary, "a") as s:
        s.write("### Workflow duplicate-key check\n\n```\n" + "\n".join(lines) + "\n```\n")
sys.exit(1 if dups or parse_errors else 0)
