#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
name=incentru-test-odoo
docker rm -fv "$name" "$name-init" "$name-sample" "$name-db" >/dev/null 2>&1 || true
docker network rm "$name" >/dev/null 2>&1 || true
docker volume rm "$name" >/dev/null 2>&1 || true
