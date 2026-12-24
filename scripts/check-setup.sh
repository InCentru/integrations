#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Checks the scripts in setup/: shellcheck, their tests, that the part both share is the same, and
# that they ask for every permission the integrations name.
#
# Usage: scripts/check-setup.sh
# Needs shellcheck (SHELLCHECK sets another command), jq and openssl.
set -euo pipefail
cd "$(dirname "$0")/.."

# Permissions the integrations name that microsoft.sh leaves out on purpose.
left_out="
Group.Read.All                                also opens messages; GroupMember.Read.All is enough
Group.ReadWrite.All                           only accepted in place of a smaller one
Directory.ReadWrite.All                       only accepted in place of a smaller one
LicenseAssignment.ReadWrite.All               only accepted in place of a smaller one
Sites.ReadWrite.All                           only accepted in place of a smaller one
DeviceManagementManagedDevices.ReadWrite.All  only accepted in place of a smaller one
Application.ReadWrite.All                     only accepted in place of another one
ChannelSettings.Read.All                      only accepted in place of another one
Organization.Read.All                         only accepted in place of another one
Organization.ReadWrite.All                    only accepted in place of another one
RoleManagement.ReadWrite.Directory            can make administrators; setup/README.md says who needs it
"

status=0
${SHELLCHECK:-shellcheck} -S warning scripts/check-setup.sh setup/*.sh setup/tests/run.sh setup/tests/bin/{az,curl,gcloud,sleep} || status=1

shared() { sed -n '/^# ---- .* from here ----$/,/^# ---- .* up to here ----$/p' "setup/$1"; }
if [ -z "$(shared microsoft.sh)" ] || ! diff <(shared google_workspace.sh) <(shared microsoft.sh); then
  echo "The part both setup scripts share is not the same."
  status=1
fi

google=$(sed -n '/^part_scopes()/,/^}/p' setup/google_workspace.sh | grep -oE '[a-z.]+')
for scope in $(grep -ohE 'https://www\.googleapis\.com/auth/[a-z._]+' integrations/google_workspace/connector.json | sort -u); do
  name=${scope##*/}
  if ! grep -qxF -- "$name" <<<"$google"; then
    echo "setup/google_workspace.sh doesn't ask for $name, which the integration uses."
    status=1
  fi
done

microsoft=$({ sed -n '/^part_permissions()/,/^}/p' setup/microsoft.sh; echo "$left_out"; } | grep -oE '[A-Za-z.-]+')
for name in $(grep -ohE '\b[A-Z][A-Za-z]+(-[A-Za-z]+)*(\.[A-Za-z]+)*\.(Read|ReadWrite|ReadBasic)(\.(All|Directory))?\b' \
  integrations/{microsoft_365,entra_id}/connector.json | sort -u); do
  if ! grep -qxF -- "$name" <<<"$microsoft"; then
    echo "setup/microsoft.sh doesn't ask for $name, which an integration names."
    status=1
  fi
done

setup/tests/run.sh || status=1
exit "$status"
