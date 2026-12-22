#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
docker rm -fv incentru-test-synapse >/dev/null 2>&1 || true
rm -rf "${RUNNER_TEMP:-${TMPDIR:-/tmp}}/incentru-test-synapse"
