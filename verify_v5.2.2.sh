#!/usr/bin/env bash
set -euo pipefail

# System Cleaner Pro v5.2.2 - Merged Windows + Linux Verification & Manifest Script
VERSION="5.2.2"
SOURCE_ZIP="SystemCleanerPro-v5.2.2-Source.zip"
SOURCE_SHA="5b7da1def0adc17498468b5bd35d95c59eda79e8e59c49ead494ec017ffcebbe"

WIN_EXE="SystemCleanerPro.exe"
WIN_SHA="3e11106e1132e7d96551ad82ad3581126bf7d9fdf54389fb6c45c9da6f829380"

LIN_BIN="SystemCleanerPro"
LIN_SHA="d13a23f36ba91d90823d4ecb116876c69b73372c4a9215954ce7bc92f5485bba"

SHA_JSON="SHA256SUMS.json"
VERSION_JSON="version.json"

verify_file() {
  local file="$1"
  local expected="$2"
  local label="$3"
  if [ -f "$file" ]; then
    local actual
    actual=$(sha256sum "$file" | awk '{print $1}')
    if [ "$actual" = "$expected" ]; then
      echo "[OK]       $label ($file): $actual"
    else
      echo "[MISMATCH] $label ($file): expected=$expected actual=$actual"
    fi
  else
    echo "[SKIP]     $label ($file) not present in current directory"
  fi
}

verify_manifests() {
  if command -v python3 >/dev/null 2>&1; then
    python3 - "$SHA_JSON" "$VERSION_JSON" "$VERSION" "$SOURCE_ZIP" "$SOURCE_SHA" "$WIN_EXE" "$WIN_SHA" "$LIN_BIN" "$LIN_SHA" <<'PY'
import json, os, sys
sha_json, ver_json, ver, src_zip, src_sha, win_exe, win_sha, lin_bin, lin_sha = sys.argv[1:10]

if os.path.isfile(sha_json):
    with open(sha_json, "r", encoding="utf-8") as f:
        data = json.load(f)
    for name, expected in ((src_zip, src_sha), (win_exe, win_sha), (lin_bin, lin_sha)):
        actual = data.get(name)
        if actual == expected:
            print(f"[OK]       {sha_json} -> {name}: {actual}")
        else:
            print(f"[MISMATCH] {sha_json} -> {name}: expected={expected} actual={actual}")
else:
    print(f"[SKIP]     {sha_json} not present in current directory")

if os.path.isfile(ver_json):
    with open(ver_json, "r", encoding="utf-8") as f:
        vdata = json.load(f)
    if vdata.get("version") == ver:
        print(f"[OK]       {ver_json} -> version: {ver}")
    else:
        print(f"[MISMATCH] {ver_json} -> version: expected={ver} actual={vdata.get('version')}")
    src = vdata.get("source", {})
    if src.get("file") == src_zip and src.get("sha256") == src_sha:
        print(f"[OK]       {ver_json} -> source: {src_zip} ({src_sha})")
    else:
        print(f"[MISMATCH] {ver_json} -> source: expected=({src_zip}, {src_sha}) actual=({src.get('file')}, {src.get('sha256')})")
    platforms = vdata.get("platforms", {})
    for key, bname, bsha in (("windows", win_exe, win_sha), ("linux", lin_bin, lin_sha)):
        p = platforms.get(key, {})
        if p.get("binary") == bname and p.get("sha256") == bsha:
            print(f"[OK]       {ver_json} -> platforms.{key}: {bname} ({bsha})")
        else:
            print(f"[MISMATCH] {ver_json} -> platforms.{key}: expected=({bname}, {bsha}) actual=({p.get('binary')}, {p.get('sha256')})")
else:
    print(f"[SKIP]     {ver_json} not present in current directory")
PY
  else
    echo "[SKIP]     python3 not available for JSON cross-check"
  fi
}

echo "=== System Cleaner Pro v${VERSION} Checksum & Manifest Verification ==="
verify_file "$SOURCE_ZIP" "$SOURCE_SHA" "Source ZIP"
verify_file "$WIN_EXE" "$WIN_SHA" "Windows EXE (signed)"
verify_file "$LIN_BIN" "$LIN_SHA" "Linux ELF"
echo "--- Manifest Cross-Check ---"
verify_manifests
