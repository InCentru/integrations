#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Packs the release of each named integration into <out>: its bundle and its release document,
# with the compatibility report in compat/<key>.json. A WebAssembly module is built from its
# source first.
#
# Usage: REPO=<repository address> COMMIT=<full commit hash> scripts/pack.sh <out> <key>...
set -euo pipefail
cd "$(dirname "$0")/.."
out=$1
shift
mkdir -p "$out"
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
for k in "$@"; do
  dir=integrations/$k
  wasm=()
  if [ -f "$dir/build.json" ]; then
    integrations build "$dir" -out "$build/$k.wasm"
    wasm=(-wasm "$build/$k.wasm")
  fi
  integrations pack -dir "$dir" -compat "compat/$k.json" -repo "$REPO" -commit "$COMMIT" "${wasm[@]}" -out "$out"
done
