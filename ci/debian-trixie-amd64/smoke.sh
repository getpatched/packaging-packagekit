#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C

pkcon --version
version=$(dpkg-query -W -f='${Version}' packagekit)
architecture=$(dpkg --print-architecture)
output=$(timeout 30s /usr/libexec/packagekit-direct --backend apt search-name packagekit) || {
  result=$?
  printf '%s\n' "$output"
  exit "$result"
}
printf '%s\n' "$output"
grep -Fx 'Exit code: success' <<< "$output"
awk -F '\t' -v package_id="packagekit;$version;$architecture;" '
  $1 == "Package: installed" && index($2, package_id) == 1 { found = 1 }
  END { exit !found }
' <<< "$output"
