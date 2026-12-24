#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Checks that every input of every action has a label (`title`) short enough for a form: at most
# four words and 40 characters.
#
# Usage: scripts/check-forms.sh <key>...
# Needs incentru on PATH (INCENTRU sets another incentru binary). Exits 1 when an input has no
# label or a long one, or when a module has an error.
set -euo pipefail
cd "$(dirname "$0")/.."
incentru=${INCENTRU:-incentru}
if [ $# -eq 0 ]; then
  echo "usage: scripts/check-forms.sh <key>..." >&2
  exit 2
fi

status=0
for key in "$@"; do
  if ! out=$("$incentru" connector check "integrations/$key" 2>&1); then
    echo "$out"
    status=1
  elif grep -E 'inputs have no title|is long for a label' <<<"$out"; then
    status=1
  fi
done
exit "$status"
