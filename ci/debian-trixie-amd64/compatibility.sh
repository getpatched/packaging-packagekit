#!/usr/bin/env bash
set -euo pipefail
python3 - <<'PY'
import ctypes
lib = ctypes.CDLL("libpackagekit-glib2.so.18")
lib.pk_package_id_check.argtypes = [ctypes.c_char_p]
lib.pk_package_id_check.restype = ctypes.c_int
if not lib.pk_package_id_check(b"sample;1.0;amd64;installed") or lib.pk_package_id_check(b"invalid"):
    raise SystemExit("PackageKit package ID compatibility failure")
PY
