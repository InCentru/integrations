#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Checks the scripts in setup/: shellcheck, their tests, that the part both share is the same, that
# they ask for every permission the integrations name, and that the addresses in the integrations'
# setup steps name a commit on main that holds the script.
#
# Usage: scripts/check-setup.sh
# Needs shellcheck (SHELLCHECK sets another command), jq, openssl and the history of main.
set -euo pipefail
cd "$(dirname "$0")/.."

# Permissions the integrations name that microsoft.sh leaves out on purpose.
left_out="
Group.Read.All                                also opens messages; only deleted groups need it to be listed
User.Invite.All                               only accepted in place of another one
Device.Read.All                               only accepted in place of another one
RoleManagement.Read.Directory                 only accepted in place of another one
RoleEligibilitySchedule.Read.Directory        shows roles people can switch on themselves, if allowed by hand
Directory.ReadWrite.All                       only accepted in place of a smaller one
LicenseAssignment.ReadWrite.All               only accepted in place of a smaller one
Sites.ReadWrite.All                           only accepted in place of a smaller one
DeviceManagementManagedDevices.ReadWrite.All  only accepted in place of a smaller one
Application.ReadWrite.All                     only accepted in place of another one
ChannelSettings.Read.All                      only accepted in place of another one
Organization.Read.All                         only accepted in place of another one
Organization.ReadWrite.All                    only accepted in place of another one
"

status=0
${SHELLCHECK:-shellcheck} -S warning scripts/check-setup.sh setup/*.sh setup/tests/run.sh setup/tests/bin/{az,curl,gcloud,sleep} || status=1

shared() { sed -n '/^# ---- .* from here ----$/,/^# ---- .* up to here ----$/p' "setup/$1"; }
if [ -z "$(shared microsoft.sh)" ] || ! diff <(shared google_workspace.sh) <(shared microsoft.sh); then
  echo "The part both setup scripts share is not the same."
  status=1
fi

google=$(sed -n '/^part_scopes()/,/^}/p' setup/google_workspace.sh | grep -oE '[a-z.]+')
for scope in $(grep -ohE 'https://www\.googleapis\.com/auth/[a-z._]*[a-z]' integrations/google_workspace/connector.json | sort -u); do
  name=${scope##*/}
  if ! grep -qxF -- "$name" <<<"$google"; then
    echo "setup/google_workspace.sh doesn't ask for $name, which the integration uses."
    status=1
  fi
done

microsoft=$({ sed -n '/^part_permissions()/,/^}/p' setup/microsoft.sh; echo "$left_out"; } | grep -oE '[A-Za-z.-]+')
for name in $(grep -ohE '\b[A-Z][A-Za-z]+(-[A-Za-z]+)*(\.[A-Za-z]+)*\.(Read|ReadWrite|ReadBasic|Create|Invite|RevokeSessions|DeleteRestore)(\.(All|Directory))?\b|\bMail\.Send\b' \
  integrations/{microsoft_365,entra_id}/connector.json | sort -u); do
  if ! grep -qxF -- "$name" <<<"$microsoft"; then
    echo "setup/microsoft.sh doesn't ask for $name, which an integration names."
    status=1
  fi
done

# The setup steps name a script at a commit, which has to be on main and hold that file.
main=origin/main
git rev-parse -q --verify "$main" >/dev/null || main=main
if [ "$(git rev-parse --is-shallow-repository)" = true ]; then
  echo "This checkout has no history, so the addresses in the setup steps can't be checked: git fetch --unshallow"
  status=1
else
  for address in $(grep -ohE 'raw\.githubusercontent\.com/InCentru/integrations/[^/ ]+/[A-Za-z0-9_./-]+' integrations/*/connector.json | sort -u); do
    rest=${address#raw.githubusercontent.com/InCentru/integrations/}
    commit=${rest%%/*} file=${rest#*/}
    if ! [[ $commit =~ ^[0-9a-f]{40}$ ]]; then
      echo "$address names no full commit."
      status=1
    elif ! git merge-base --is-ancestor "$commit" "$main" 2>/dev/null; then
      echo "$address: that commit isn't on main."
      status=1
    elif ! git cat-file -e "$commit:$file" 2>/dev/null; then
      echo "$address: that commit has no such file."
      status=1
    fi
  done
fi

setup/tests/run.sh || status=1
exit "$status"
