#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
docker rm -fv incentru-test-glpi incentru-test-glpi-db >/dev/null 2>&1 || true
docker network rm incentru-test-glpi >/dev/null 2>&1 || true
