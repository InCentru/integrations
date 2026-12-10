#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
docker rm -f incentru-test-wordpress incentru-test-wordpress-db >/dev/null 2>&1 || true
docker network rm incentru-test-wordpress >/dev/null 2>&1 || true
