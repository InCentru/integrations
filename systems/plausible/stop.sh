#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
prefix=incentru-test-plausible
docker rm -fv "$prefix-app" "$prefix-events" "$prefix-db" >/dev/null 2>&1 || true
docker network rm "$prefix" >/dev/null 2>&1 || true
