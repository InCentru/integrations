#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Runs the fixtures in more-tests/<key> against each named integration, or against every one that
# has some. A release holds at most 200 files, so an integration with more fixtures than fit keeps
# the rest there. They have the same format as those in integrations/<key>/tests.
#
# Usage: scripts/more-tests.sh [<key>...]
set -euo pipefail
cd "$(dirname "$0")/.."
if [ $# = 0 ]; then
  for d in more-tests/*/; do
    [ -d "$d" ] && set -- "$@" "$(basename "$d")"
  done
fi
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
status=0
for k in "$@"; do
  [ -d "more-tests/$k" ] || continue
  mkdir "$work/$k"
  find "integrations/$k" -mindepth 1 -maxdepth 1 ! -name tests -exec cp -R {} "$work/$k/" \;
  cp -R "more-tests/$k" "$work/$k/tests"
  incentru connector test "$work/$k" || status=1
done
exit "$status"
