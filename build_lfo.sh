#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$ROOT/open-field-packs"
SDK="$ROOT/../open-field"
VERSION="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["version"])' "$REPO/lfo/recipe.json")"
mkdir -p "$ROOT/builds" "$ROOT/versions/v$VERSION"
(
  cd "$SDK"
  if [[ -e lfo || -L lfo || -e shared || -L shared ]]; then
    echo "SDK already has lfo or shared; refusing to overwrite either." >&2
    exit 1
  fi
  ln -s "$REPO/lfo" lfo
  trap 'rm -f lfo' EXIT
  ln -s "$REPO/shared" shared
  trap 'rm -f lfo shared' EXIT
  python3 -I tools/pack_build.py pictures --recipe lfo/recipe.json --out lfo/build_r15_lfo_pictures.s
  python3 -I tools/pack_build.py card --recipe lfo/recipe.json --out lfo/build_r15_lfo_card.s
)
cd "$REPO"
if [[ -e out ]]; then
  BACKUP="$(mktemp -d "$ROOT/builds/previous-out.XXXXXX")"
  mv out "$BACKUP/out"
fi
status=0
python3 -I build.py --open-field "$SDK" || status=$?
if [[ "$status" -gt 1 || ! -s out/lfo.pack ]]; then
  echo "Build failed. Inspect $REPO/out/build.log" >&2
  exit 1
fi
# Reject the known unresolved import before publishing a test build.
# The pack's name table contains imported/exported names, not local code labels.
python3 -c 'import pathlib,sys; b=pathlib.Path(sys.argv[1]).read_bytes(); sys.exit("Build stopped: _memset still appears in the pack name table; do not install this build.") if b"_memset\x00" in b else None' out/lfo.pack
cp out/lfo.pack "$ROOT/versions/v$VERSION/lfo.pack"
cp out/lfo.pack "$ROOT/builds/lfo.pack"
echo "Ready: $ROOT/versions/v$VERSION/lfo.pack"
