#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Runs an integration's live scenarios against each system version in its compat.json, or against
# one version, in containers started by systems/<setup>/start.sh.
#
# Usage: scripts/test-live.sh <key> [<version>]
# Needs docker, jq and incentru on PATH (INCENTRU sets another incentru binary). Results go to
# results/<key>.live.<version>.json. Exits 1 when a version's result differs from its "expect".
set -euo pipefail
cd "$(dirname "$0")/.."
key=$1 only=${2:-}
dir=integrations/$key
incentru=${INCENTRU:-incentru}
setup=$(jq -r '.live.setup // empty' "$dir/compat.json")
if [ -z "$setup" ]; then
  echo "$key has no live tests" >&2
  exit 1
fi
mkdir -p results
env_file=$(mktemp)
trap 'systems/$setup/stop.sh; rm -f "$env_file"' EXIT

status=0
while IFS=$'\t' read -r version image expect; do
  if [ -n "$only" ] && [ "$only" != "$version" ]; then
    continue
  fi
  echo "== $key against $setup $version ($image)"
  systems/"$setup"/start.sh "$image" "$env_file" "$version"
  result=pass
  "$incentru" connector test --live --env-file "$env_file" --json "$dir" > "results/$key.live.$version.json" || result=fail
  systems/"$setup"/stop.sh
  echo "$key $version: $result (expected $expect)"
  if [ "$result" != "$expect" ]; then
    status=1
  fi
done < <(jq -r '.live.versions[] | [.version, .image, (.expect // "pass")] | @tsv' "$dir/compat.json")
exit "$status"
