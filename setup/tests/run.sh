#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Runs the setup scripts against stand-ins for gcloud, az and curl (tests/bin), and checks what they
# called, showed and left behind. Nothing here reaches Google or Microsoft.
#
# Usage: setup/tests/run.sh
set -euo pipefail
cd "$(dirname "$0")/.."

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
openssl genrsa -out "$WORK/key.pem" 2048 2>/dev/null
openssl rsa -in "$WORK/key.pem" -pubout -out "$WORK/public.pem" 2>/dev/null
export LC_ALL=C TMPDIR=$WORK/tmp PATH="$PWD/tests/bin:$PATH" FAKE
failures=0
name=""

# Starts a test with nothing made yet.
begin() {
  name=$1
  FAKE=$WORK/fake
  rm -rf "$FAKE" "$TMPDIR"
  mkdir -p "$FAKE" "$TMPDIR"
  cp "$WORK"/*.pem "$FAKE/"
  echo "- $name"
}

wrong() {
  echo "  WRONG: $1"
  failures=$((failures + 1))
}

# run SCRIPT EXIT_CODE ANSWERS [ARGUMENTS]: runs a script with one answer on each line.
run() {
  local script=$1 expected=$2 answers=$3 status=0 before
  shift 3
  : >"$FAKE/calls"
  before=$(ls -d /dev/shm/incentru.* 2>/dev/null || true)
  printf '%b' "$answers" | bash "$script" "$@" >"$FAKE/screen" 2>&1 || status=$?
  if [ "$status" != "$expected" ]; then
    wrong "exit code $status, not $expected"
    tail -5 "$FAKE/screen"
  fi
  [ "$(ls -d /dev/shm/incentru.* 2>/dev/null || true)" = "$before" ] && [ -z "$(ls -A "$TMPDIR")" ] || wrong "files were left behind"
  # A secret on a command line can be read by others on the same machine.
  ! grep -qE 'BEGIN PRIVATE|ya29|client-secret~value|eyJ' "$FAKE/calls" || wrong "a secret was on a command line"
}

shows() { grep -qF -- "$1" "$FAKE/screen" || wrong "the screen doesn't show: $1"; }
hides() { ! grep -qF -- "$1" "$FAKE/screen" || wrong "the screen shows: $1"; }
calls() { grep -qE -- "$1" "$FAKE/calls" || wrong "no call like: $1"; }
never() { ! grep -qE -- "$1" "$FAKE/calls" || wrong "a call like: $1"; }
same() { [ "$1" = "$2" ] || wrong "got \"$1\", not \"$2\""; }
value() { sed -n "s/^$1: //p" "$FAKE/screen"; }

changes_google='projects (create|delete)|services enable|service-accounts (create|update|delete)|keys (create|delete)|set-policy|add-iam'
changes_microsoft='--method (post|patch|delete)'
look_scopes=admin.directory.user.readonly,admin.directory.group.readonly,admin.directory.group.member.readonly,admin.directory.orgunit.readonly,admin.directory.resource.calendar.readonly,admin.reports.audit.readonly,admin.reports.usage.readonly
short_scopes() { value scopes | sed 's|https://www.googleapis.com/auth/||g'; }

echo "google_workspace.sh"

begin "a first run that only looks"
touch "$FAKE/not-ready" "$FAKE/new-key"
run google_workspace.sh 0 '\ny\n\n\n\n'
same "$(value subject)" admin@example.org
same "$(short_scopes)" "$look_scopes"
hides mail_from
same "$(value service_account_json | jq -r .private_key)" "$(cat "$WORK/key.pem")"
same "$(grep -cE '^[a-z_]+: .*[[:space:]]' "$FAKE/screen")" 0
same "$(grep -c '^token' "$FAKE/calls")" 8
shows 112233445566778899000
shows '----- incentru: google_workspace -----'
never 'drive.googleapis.com|gmail.googleapis.com|set-policy|add-iam'
project=$(ls "$FAKE/projects")

name="running it again with nothing new"; echo "- $name"
run google_workspace.sh 0 '1\n\ny\n\n\n'
never 'projects create|service-accounts (create|update)|keys create'
hides service_account_json
hides 'others with access'
shows "The key isn't in the block"
same "$(short_scopes)" "$look_scopes"

name="running it again to add people and mail settings"; echo "- $name"
run google_workspace.sh 0 '1\n2, 4\ny\n\n\n'
calls "service-accounts update .*--description=incentru-setup: look people mail"
calls 'services enable admin.googleapis.com gmail.googleapis.com iam.googleapis.com'
never 'keys create|projects create'
same "$(short_scopes)" admin.directory.resource.calendar.readonly,admin.reports.audit.readonly,admin.reports.usage.readonly,admin.directory.user,admin.directory.group,admin.directory.group.member,admin.directory.orgunit,admin.directory.user.security,gmail.settings.basic,gmail.settings.sharing

name="asking for fewer parts keeps the earlier ones"; echo "- $name"
run google_workspace.sh 0 '1\ny\n\n\n' --parts look
never 'service-accounts update'

name="a new key"; echo "- $name"
run google_workspace.sh 0 '1\n\ny\n\n\n\n' --new-key
same "$(value service_account_json | jq -r .private_key_id)" key2
same "$(ls "$FAKE/projects/$project/keys" | wc -l)" 2

name="a project someone else has access to is shown with them"; echo "- $name"
echo user:mallory@example.org >"$FAKE/projects/$project/others"
run google_workspace.sh 0 '1\n\nn\n'
shows 'others with access: user:mallory@example.org'
never "$changes_google"

name="a new project instead of the one found"; echo "- $name"
run google_workspace.sh 0 'n\n\ny\n\n\n\n'
calls 'projects create'
same "$(ls "$FAKE/projects" | wc -l)" 2

name="several projects: remove deletes only the chosen one"; echo "- $name"
chosen=$(ls "$FAKE/projects" | sed -n 2p)
run google_workspace.sh 0 "2\n$chosen\n" remove
[ ! -e "$FAKE/projects/$chosen" ] || wrong "the chosen project is still there"
same "$(grep -cE -- "$changes_google" "$FAKE/calls")" 1
calls "projects delete $chosen --quiet"
shows 'delete the entry with the client ID 112233445566778899000'

begin "remove with another ID deletes nothing"
run google_workspace.sh 0 '\ny\n\n\n\n'
run google_workspace.sh 0 '1\nincentru\n' remove
never "$changes_google"
shows 'Nothing was deleted'

name="remove keeps a project that is used for something else"; echo "- $name"
project=$(ls "$FAKE/projects")
echo "other@$project.iam.gserviceaccount.com" >"$FAKE/projects/$project/other-accounts"
run google_workspace.sh 0 "1\n$project\n" remove
never 'projects delete'
calls 'service-accounts delete incentru@'

begin "remove with nothing made"
run google_workspace.sh 0 '' remove
shows 'There is nothing to remove'

begin "a project the person names"
mkdir -p "$FAKE/projects/my-project/keys"
run google_workspace.sh 0 'y\n\n\n\n' --project my-project --parts files,rooms
never 'projects create'
calls 'services enable admin.googleapis.com drive.googleapis.com groupssettings.googleapis.com iam.googleapis.com --project=my-project'
same "$(short_scopes | tr , '\n' | grep -c -e '^drive$' -e '^admin.datatransfer$' -e '^apps.groups.settings$' -e '^admin.directory.resource.calendar$')" 4
run google_workspace.sh 0 'my-project\n' remove --project my-project
never 'projects delete'
calls 'service-accounts delete incentru@my-project'

begin "a project the person named after the script isn't taken for one it made"
mkdir -p "$FAKE/projects/incentru-setup/keys"
run google_workspace.sh 0 'y\n\n\n\n' --project incentru-setup --parts look
run google_workspace.sh 0 'incentru-setup\n' remove --project incentru-setup
never 'projects delete'
calls 'service-accounts delete incentru@incentru-setup'

begin "a service account someone else made is left alone"
mkdir -p "$FAKE/projects/my-project/keys"
echo "their own" >"$FAKE/projects/my-project/account"
run google_workspace.sh 1 'y\n' --project my-project --parts look
run google_workspace.sh 1 'my-project\n' remove --project my-project
never "$changes_google"

for policy in iam.managed.disableServiceAccountKeyCreation iam.disableServiceAccountKeyCreation; do
  begin "keys are blocked by $policy, then allowed"
  echo "$policy" >"$FAKE/key-policy"
  run google_workspace.sh 1 '\ny\n'
  shows "/policies/$policy\""
  same "$(grep -c '"enforce":false' "$FAKE/screen")" 1
  shows 'add-iam-policy-binding 424242'
  shows 'remove-iam-policy-binding 424242'
  never 'set-policy|add-iam-policy-binding|keys delete'
  rm "$FAKE/key-policy"
  run google_workspace.sh 0 '1\n\ny\n\n\n\n'
  never 'projects create|service-accounts create'
  calls 'keys create'
  shows service_account_json
done

begin "a scope that isn't allowed yet, then is"
echo https://www.googleapis.com/auth/admin.directory.orgunit.readonly >"$FAKE/refused"
run google_workspace.sh 0 '\ny\n\n\n\n\n'
shows '  not yet  https://www.googleapis.com/auth/admin.directory.orgunit.readonly'
shows '1 of the scopes'
same "$(grep -c '^token' "$FAKE/calls")" 14

begin "going on without a scope"
echo https://www.googleapis.com/auth/drive >"$FAKE/refused"
run google_workspace.sh 0 'y\n\n\ngo on\n\n' --parts files
shows service_account_json

begin "an administrator who doesn't exist"
run google_workspace.sh 0 '\ny\nnobody\nnobody@example.org\n\nadmin@example.org\n\n'
shows "That isn't an e-mail address"
shows "Google doesn't accept nobody@example.org"
same "$(value subject)" admin@example.org

begin "stopping before the key is shown deletes the key"
run google_workspace.sh 1 '\ny\n\n'
calls 'keys delete key1'
same "$(ls "$FAKE"/projects/*/keys)" ""
hides service_account_json

begin "sending email"
echo https://www.googleapis.com/auth/gmail.send >"$FAKE/refused"
run google_workspace.sh 0 '6\ny\n\nreports\nreports@example.org\n\n\n\n'
calls 'services enable admin.googleapis.com gmail.googleapis.com iam.googleapis.com'
shows "whoever has the key can send as anyone in your organisation"
shows "That isn't an e-mail address"
shows '  not yet  https://www.googleapis.com/auth/gmail.send'
same "$(value mail_from)" reports@example.org
same "$(value subject)" admin@example.org
same "$(short_scopes)" "$look_scopes,gmail.send"
calls '^token reports@example.org https://www.googleapis.com/auth/gmail.send$'
same "$(grep '^token' "$FAKE/calls" | sort -u | grep -c '^token reports@')" 1
never '^token admin@example.org .*gmail.send'

name="running it again keeps sending and asks for the address"; echo "- $name"
run google_workspace.sh 0 '1\n\ny\n\nalerts@example.org\n\n'
same "$(value mail_from)" alerts@example.org
hides service_account_json

begin "an address to send from that doesn't exist"
run google_workspace.sh 0 'y\n\nnobody@example.org\n\nreports@example.org\n\n' --parts send
shows "Google doesn't accept nobody@example.org as an account to send email from"
hides 'as the administrator'
same "$(value mail_from)" reports@example.org
same "$(value subject)" admin@example.org

begin "finding and binning messages"
run google_workspace.sh 0 '7\ny\n\n\n\n'
calls 'services enable admin.googleapis.com gmail.googleapis.com iam.googleapis.com'
shows "whoever has the key can read, change and send everyone's mail"
same "$(short_scopes)" "$look_scopes,gmail.modify"
calls '^token admin@example.org https://www.googleapis.com/auth/gmail.modify$'
hides mail_from

begin "administrator roles"
run google_workspace.sh 0 '8\ny\n\n\n\n'
calls 'services enable admin.googleapis.com iam.googleapis.com'
shows 'Whoever has the key can make anyone an administrator'
same "$(short_scopes)" "$look_scopes,admin.directory.rolemanagement"
calls '^token admin@example.org https://www.googleapis.com/auth/admin.directory.rolemanagement$'

name="running it again adds licences and keeps the roles"; echo "- $name"
run google_workspace.sh 0 '1\n9\ny\n\n\n\n'
calls 'services enable .*licensing.googleapis.com'
shows 'Giving one can cost money'
same "$(short_scopes)" "$look_scopes,admin.directory.rolemanagement,apps.licensing"

begin "answering no changes nothing"
run google_workspace.sh 0 '1 2 3 4 5\nn\n'
never "$changes_google"
shows 'Nothing was changed'

begin "not signed in"
touch "$FAKE/signed-out"
run google_workspace.sh 1 ''
shows 'gcloud auth login'

begin "making projects isn't allowed"
touch "$FAKE/no-projects"
run google_workspace.sh 1 '\ny\n'
shows resourcemanager.projects.create
shows 'accept them'
never 'services enable'

begin "wrong arguments and answers"
run google_workspace.sh 1 '' --parts look,everything
run google_workspace.sh 1 '' --project '--help me'
run google_workspace.sh 1 '' --force
run google_workspace.sh 0 '10\n*\nn\nn\n1\nn\n'
shows 'Type only numbers from 1 to 9.'
never "$changes_google"
run google_workspace.sh 0 '' --help
shows '--new-key'

echo "microsoft.sh"
app=22222222-2222-2222-2222-222222222221
names() { # the permissions of the first app, by name
  jq -r --slurpfile graph tests/bin/graph.json '.requiredResourceAccess[].resourceAccess[].id as $id
    | $graph[0].appRoles[] | select(.id == $id) | .value' "$FAKE/apps/object-1.json" | sort | tr '\n' ' '
}
look_names="Application.Read.All AuditLog.Read.All Channel.ReadBasic.All DeviceManagementManagedDevices.Read.All Directory.Read.All GroupMember.Read.All LicenseAssignment.Read.All MailboxSettings.Read Reports.Read.All TeamMember.Read.All User.Read.All UserAuthenticationMethod.Read.All "

begin "a first run that only looks"
touch "$FAKE/not-ready" "$FAKE/consent"
run microsoft.sh 0 'y\n\ny\n\n'
same "$(value tenant_id)" 11111111-1111-1111-1111-111111111111
same "$(value client_id)" "$app"
same "$(value client_secret)" client-secret~value
same "$(names)" "$look_names"
hides mail_from
hides ExchangeOnline
hides 'message traces'
never 8bd644d1
shows '----- incentru: microsoft_365, entra_id -----'
same "$(jq -r .signInAudience "$FAKE/apps/object-1.json")" AzureADMyOrg

name="running it again with nothing new"; echo "- $name"
run microsoft.sh 0 'y\n1\n\ny\n'
never "$changes_microsoft"
hides client_secret
hides 'others who can use it'
same "$(value client_id)" "$app"

name="running it again to add files"; echo "- $name"
run microsoft.sh 0 'y\n1\n3\ny\n'
same "$(names)" "$(echo "$look_names Files.ReadWrite.All Sites.Read.All" | tr ' ' '\n' | grep . | sort | tr '\n' ' ')"
never 'method post'

name="asking for fewer parts keeps the earlier ones"; echo "- $name"
run microsoft.sh 0 'y\n1\ny\n' --parts look
never "$changes_microsoft"

name="a new secret keeps the old one"; echo "- $name"
run microsoft.sh 0 'y\n1\n\ny\n\n' --new-secret
same "$(jq '.passwordCredentials | length' "$FAKE/apps/object-1.json")" 2
shows client_secret

name="an app with other owners and permissions is shown with them"; echo "- $name"
echo mallory@example.org >"$FAKE/owners"
role=$(jq -r '.appRoles[] | select(.value == "RoleManagement.ReadWrite.Directory") | .id' tests/bin/graph.json)
jq --arg role "$role" '.requiredResourceAccess[0].resourceAccess += [{id: $role, type: "Role"}]
  | .requiredResourceAccess += [{resourceAppId: "other-api", resourceAccess: [{id: "other-role", type: "Role"}]}]' \
  "$FAKE/apps/object-1.json" >"$FAKE/new"
mv "$FAKE/new" "$FAKE/apps/object-1.json"
run microsoft.sh 0 'y\n1\n\nn\n'
shows 'others who can use it: mallory@example.org'
hides 'may not see everyone'
shows '      RoleManagement.ReadWrite.Directory'
shows '      Role other-role of the application other-api'
never "$changes_microsoft"

name="owners that can't be read, a second secret and a name with control characters"; echo "- $name"
touch "$FAKE/hidden" "$FAKE/principal-secret"
jq '.displayName = "incentru\u001b[8m"' "$FAKE/apps/object-1.json" >"$FAKE/new"
mv "$FAKE/new" "$FAKE/apps/object-1.json"
run microsoft.sh 0 'y\n1\n\nn\n'
shows 'may not see everyone who can use it'
shows 'under Enterprise applications: 1'
hides $'\e'
rm "$FAKE/hidden" "$FAKE/principal-secret"

name="adding a part keeps permissions the script doesn't know"; echo "- $name"
run microsoft.sh 0 'y\n1\n4\ny\n\ngo on\n'
same "$(jq -c '[.requiredResourceAccess[] | select(.resourceAppId == "other-api")]' "$FAKE/apps/object-1.json")" \
  '[{"resourceAppId":"other-api","resourceAccess":[{"id":"other-role","type":"Role"}]}]'
same "$(names | grep -c RoleManagement.ReadWrite.Directory)" 1

name="a new app instead of the one found, then remove deletes only that"; echo "- $name"
run microsoft.sh 0 'y\nn\n\ny\n\n'
calls 'method post --url https://graph.microsoft.com/v1.0/applications '
run microsoft.sh 0 '2\n22222222-2222-2222-2222-222222222222\n' remove
same "$(grep -cE -- "$changes_microsoft" "$FAKE/calls")" 1
same "$(ls "$FAKE/apps")" object-1.json

name="remove with another ID deletes nothing"; echo "- $name"
run microsoft.sh 0 '1\nincentru\n' remove
never "$changes_microsoft"

begin "remove with nothing made"
run microsoft.sh 0 '' remove
shows 'There is nothing to remove'

begin "an app the person names"
mkdir -p "$FAKE/apps"
touch "$FAKE/consent"
jq -n --arg id "$app" '{id: "object-1", appId: $id, displayName: "Our app", tags: [],
  passwordCredentials: [{displayName: "other use", keyId: "secret-0", endDateTime: "2999-01-01T00:00:00Z"}]}' >"$FAKE/apps/object-1.json"
run microsoft.sh 0 'y\ny\n\n' --app "$app" --parts teams
same "$(value client_id)" "$app"
same "$(names | wc -w)" 16
shows client_secret
run microsoft.sh 0 '' remove --app "$app"
never "$changes_microsoft"
shows "This script didn't make the app"

begin "permissions nobody accepted yet, then accepted"
touch "$FAKE/consent-late"
run microsoft.sh 0 'y\n\ny\n\ngo on\n\n'
shows "https://login.microsoftonline.com/11111111-1111-1111-1111-111111111111/adminconsent?client_id=$app"
shows 'Not ready yet'
shows 'Not accepted yet:'
shows '  Reports.Read.All'
shows client_secret

begin "stopping before the secret is shown deletes the secret"
run microsoft.sh 1 'y\n\ny\n'
calls removePassword
same "$(jq '.passwordCredentials | length' "$FAKE/apps/object-1.json")" 0
hides client-secret~value

begin "secrets are blocked by a policy, then allowed"
touch "$FAKE/secret-policy" "$FAKE/consent"
run microsoft.sh 1 'y\n\ny\n'
shows 'as per assigned policy'
shows 'a rule that forbids client secrets'
rm "$FAKE/secret-policy"
run microsoft.sh 0 'y\n1\n\ny\n\n'
never 'v1.0/applications --headers'
shows client_secret

begin "sending email from one mailbox"
touch "$FAKE/consent"
run microsoft.sh 0 "y\n6\nreports\no'neil@example.org\nmaybe\n\ny\n\n"
same "$(names)" "$look_names"
same "$(value mail_from)" "o'neil@example.org"
hides '      Mail.Send'
shows "That isn't an e-mail address"
shows 'Type y or n.'
shows "New-ServicePrincipal -AppId $app -ObjectId principal-object -DisplayName incentru"
shows "\$id = (Get-Mailbox 'o''neil@example.org' -ErrorAction Stop).ExternalDirectoryObjectId; \$id"
shows "New-ManagementScope -Name 'incentru sends email' -RecipientRestrictionFilter \"ExternalDirectoryObjectId -eq '\$id'\""
shows "New-ManagementRoleAssignment -App principal-object -Role 'Application Mail.Send' -CustomResourceScope 'incentru sends email'"
shows "Test-ServicePrincipalAuthorization -Identity $app -Resource 'o''neil@example.org'"
hides 'This limit does nothing yet'

name="running it again doesn't know about the limit, and shows the commands when asked"; echo "- $name"
run microsoft.sh 0 'y\n1\n\ny\n'
hides ExchangeOnline
hides mail_from
run microsoft.sh 0 'y\n1\n6\nreports@example.org\ny\ny\n'
never "$changes_microsoft"
shows "New-ServicePrincipal -AppId $app -ObjectId principal-object -DisplayName incentru"
same "$(value mail_from)" reports@example.org

begin "sending email from every mailbox, then limiting it"
touch "$FAKE/consent"
run microsoft.sh 0 'y\n6\nreports@example.org\nn\ny\n\n'
same "$(names | tr ' ' '\n' | grep -c '^Mail.Send$')" 1
same "$(value mail_from)" reports@example.org
shows '      Mail.Send'
shows 'Mail.Send lets the app send email as anyone in your organisation, not only as reports@example.org'
hides ExchangeOnline
run microsoft.sh 0 'y\n1\n\nreports@example.org\n\ny\n'
never "$changes_microsoft"
shows ExchangeOnline
shows 'This limit does nothing yet'
shows 'Revoke admin consent'

name="a limit while Mail.Send was accepted but isn't asked for"; echo "- $name"
send=$(jq -r '.appRoles[] | select(.value == "Mail.Send") | .id' tests/bin/graph.json)
jq --arg id "$send" '.requiredResourceAccess[0].resourceAccess |= map(select(.id != $id))' "$FAKE/apps/object-1.json" >"$FAKE/new"
mv "$FAKE/new" "$FAKE/apps/object-1.json"
echo "$send" >"$FAKE/also-accepted"
run microsoft.sh 0 'y\n1\n6\nreports@example.org\n\ny\n'
shows 'This limit does nothing yet'
rm "$FAKE/also-accepted"
run microsoft.sh 0 'y\n1\n6\nreports@example.org\n\ny\n'
hides 'This limit does nothing yet'

begin "answering no changes nothing"
run microsoft.sh 0 'n\n'
run microsoft.sh 0 'y\n2 3 4 5\nn\n'
never "$changes_microsoft"
hides RoleManagement

begin "each of the powerful choices"
touch "$FAKE/consent"
run microsoft.sh 0 'y\n7 8 9\ny\n\n'
same "$(names)" "$(echo "$look_names UserAuthenticationMethod.ReadWrite.All Group.ReadWrite.All RoleManagement.ReadWrite.Directory" | tr ' ' '\n' | grep . | sort | tr '\n' ' ')"
shows "Whoever has the secret can also make a temporary pass"
shows 'it also opens the messages and calendars of groups'
shows 'can then make anyone an administrator'

begin "mail settings add Microsoft's app for message traces"
touch "$FAKE/consent"
run microsoft.sh 0 'y\n4\ny\n\n'
calls 'body {"appId":"8bd644d1-64a1-4d4b-ae52-2e0cbf64e373"}'
shows "Microsoft's own app for message traces is added to your directory"
shows 'It can take some hours'
shows client_secret
run microsoft.sh 0 'y\n1\n\ny\n'
never "$changes_microsoft"

begin "Microsoft's app for message traces is refused"
touch "$FAKE/consent" "$FAKE/no-trace"
run microsoft.sh 0 'y\n4\ny\n\n'
shows 'Insufficient privileges'
shows 'az ad sp create --id 8bd644d1-64a1-4d4b-ae52-2e0cbf64e373'
shows client_secret

begin "an app from before some permissions were needed"
mkdir -p "$FAKE/apps"
touch "$FAKE/consent" "$FAKE/principal-$app"
old='User.Read.All User.ReadWrite.All User-PasswordProfile.ReadWrite.All GroupMember.ReadWrite.All MailboxSettings.ReadWrite'
jq --arg id "$app" --arg names "$old" '($names | split(" ")) as $names | {id: "object-1", appId: $id, displayName: "incentru",
  tags: ["incentru-setup"], passwordCredentials: [{displayName: "incentru", keyId: "secret-0", endDateTime: "2999-01-01T00:00:00Z"}],
  requiredResourceAccess: [{resourceAppId: "00000003-0000-0000-c000-000000000000",
    resourceAccess: [.appRoles[] | select(.value as $value | $names | index($value)) | {id, type: "Role"}]}]}' \
  tests/bin/graph.json >"$FAKE/apps/object-1.json"
run microsoft.sh 0 'y\n1\n\nn\n'
shows 'Allowed before: people, mail.'
hides 'Chosen before, and kept'
shows '      User.ReadWrite.All  (from people, chosen before)'
hides User.RevokeSessions.All
never "$changes_microsoft"
run microsoft.sh 0 'y\n1\n2\ny\n'
same "$(names | tr ' ' '\n' | grep -cE '^(User.RevokeSessions.All|User.DeleteRestore.All|Device.ReadWrite.All|MailboxSettings.ReadWrite)$')" 4
same "$(names | grep -c ExchangeMessageTrace)" 0
run microsoft.sh 0 'y\n1\n\nn\n'
shows 'Allowed before: mail.'
shows 'Chosen before, and kept: look, people.'

begin "a permission this directory doesn't have"
touch "$FAKE/consent"
echo Team.Create >"$FAKE/unknown-permissions"
run microsoft.sh 0 'y\n2\ny\n\n'
shows client_secret
run microsoft.sh 1 'y\n1\n5\n'
shows 'Microsoft has no permission called Team.Create in this directory'
never "$changes_microsoft"

begin "not signed in"
touch "$FAKE/signed-out"
run microsoft.sh 1 ''
shows 'az login --allow-no-subscriptions'

begin "making apps isn't allowed"
touch "$FAKE/no-apps"
run microsoft.sh 1 'y\n\ny\n'
shows 'Insufficient privileges'
shows 'Application Developer'

begin "wrong arguments"
run microsoft.sh 1 '' --app incentru
run microsoft.sh 1 '' --parts rooms
run microsoft.sh 0 '' --help
shows '--new-secret'

if [ "$failures" != 0 ]; then
  echo "$failures checks failed"
  exit 1
fi
echo "All setup script tests passed."
