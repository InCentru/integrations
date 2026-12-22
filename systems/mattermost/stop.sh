#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
docker rm -fv incentru-test-mattermost incentru-test-mattermost-db >/dev/null 2>&1 || true
docker network rm incentru-test-mattermost >/dev/null 2>&1 || true
