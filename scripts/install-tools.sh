#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Installs incentru and the integrations tool at the version in incentru.version, the version every
# test and release in this repository uses. In a GitHub workflow it also puts them on the PATH.
set -euo pipefail
cd "$(dirname "$0")/.."
version=$(tr -d '[:space:]' < incentru.version)
for attempt in 1 2 3; do
  if go install "github.com/InCentru/incentru/cmd/incentru@$version" \
      "github.com/InCentru/incentru/tools/integrations@$version"; then
    break
  fi
  if [ "$attempt" = 3 ]; then
    exit 1
  fi
  echo "go install failed; trying again in 30 seconds" >&2
  sleep 30
done
bin=$(go env GOBIN)
bin=${bin:-$(go env GOPATH)/bin}
if [ -n "${GITHUB_PATH:-}" ]; then
  echo "$bin" >> "$GITHUB_PATH"
fi
"$bin/incentru" version 2>/dev/null || true
