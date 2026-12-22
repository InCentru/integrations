#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
docker rm -fv incentru-test-woocommerce incentru-test-woocommerce-db >/dev/null 2>&1 || true
docker network rm incentru-test-woocommerce >/dev/null 2>&1 || true
