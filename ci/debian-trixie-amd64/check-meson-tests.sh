#!/usr/bin/env bash
set -euo pipefail

build_dir="obj-$(dpkg-architecture -qDEB_HOST_GNU_TYPE)"
log_dir="$build_dir/meson-logs"
meson test -C "$build_dir" --no-rebuild --num-processes 1 --verbose \
  --logbase getpatched-upstream pk-test-private apt-backend-tests

python3 - "$log_dir/getpatched-upstream.json" <<'PY'
import json
from pathlib import Path
import re
import sys

expected = {"pk-test-private": 11, "apt-backend-tests": 7}
seen = set()
for line in Path(sys.argv[1]).read_text().splitlines():
    record = json.loads(line)
    name = record["name"].rsplit(":", 1)[-1].strip()
    if name not in expected or name in seen or record["result"] != "OK":
        raise SystemExit(f"Unexpected Meson test result for {name}: {record['result']}")
    output = record["stdout"]
    cases = re.findall(r"^ok [0-9]+ /[^\n]+$", output, re.MULTILINE)
    if len(cases) != expected[name] or re.search(r"#\s*(?:SKIP|TODO)\b", output, re.IGNORECASE):
        raise SystemExit(f"{name} did not run all {expected[name]} upstream cases")
    seen.add(name)
if seen != set(expected):
    raise SystemExit(f"Missing Meson tests: {sorted(set(expected) - seen)}")
PY
