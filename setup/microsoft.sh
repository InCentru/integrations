#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Connects incentru to Microsoft 365 and Entra ID. Run it as an administrator, in Azure Cloud Shell
# (https://shell.azure.com, which needs an Azure subscription) or in any terminal with az and jq.
#
#   bash incentru.sh                           set up, or add to an earlier setup
#   bash incentru.sh remove                    take away what this script made
#
#   --parts look,people,files   what incentru may do, without the menu. The parts are look, people,
#                               files, mail, teams, send, signin, groups and roles
#   --app CLIENT_ID             use this app registration instead of a new one
#   --new-secret                make another secret when there is one already
#   --help                      show this text
#
# What it makes: one app registration called incentru in your directory, and one client secret for
# it, valid for a year. It says what it is about to do and asks before doing it. It keeps no copy
# of the secret: the secret is shown once, at the end. For the part mail it also adds Microsoft's own
# app for message traces to your directory.
#
# The app can do nothing until a Global Administrator or a Privileged Role Administrator accepts
# its permissions on a Microsoft page. The script gives the address, then checks it. Sending email
# from one mailbox only is allowed in Exchange instead: the script shows the commands for that.
set -feuo pipefail

GRAPH=https://graph.microsoft.com/v1.0
GRAPH_APP=00000003-0000-0000-c000-000000000000  # Microsoft Graph's own client ID, in every directory
TRACE_APP=8bd644d1-64a1-4d4b-ae52-2e0cbf64e373  # Microsoft's own app that answers message traces
TAG=incentru-setup

PART_NAMES="look people files mail teams send signin groups roles"

part_text() {
  case $1 in
    look) echo "Only look: people and their sign-ins, groups, licences, apps, teams, devices, mailbox settings and use. Always included." ;;
    people) echo "People: add, change, suspend, delete and bring back people, reset passwords, sign them out, change who is in groups, licences, turn devices off." ;;
    files) echo "Files: read, change and share everyone's files in OneDrive and SharePoint." ;;
    mail) echo "Mail settings: change rules, forwarding and out-of-office, and see who wrote to whom, when and with which subject. It can't read mail, but forwarding decides who else gets it." ;;
    teams) echo "Teams: make and archive teams, change members and channels. It can't read messages." ;;
    send) echo "Send email: send as an address you choose, for reports and alerts. You can limit it to that one mailbox." ;;
    signin) echo "Ways of signing in: remove a phone or an authenticator app. Whoever has the secret can also make a temporary pass and get into anyone's account." ;;
    groups) echo "Groups: make, change and delete groups. Microsoft has no smaller permission for this, and it also opens the messages and calendars of groups." ;;
    roles) echo "Admin roles: give and take them. Whoever has the secret can then make anyone an administrator, and the app itself too." ;;
  esac
}

# The Microsoft Graph application permissions of a part. The first one is what makes the part: an app
# that asks for it was given the part, perhaps before the others were in the list. Group.Read.All is left
# out on purpose: it would let the app read the messages in groups and channels.
part_permissions() {
  case $1 in
    look) echo "User.Read.All GroupMember.Read.All Directory.Read.All LicenseAssignment.Read.All
      Application.Read.All Reports.Read.All MailboxSettings.Read TeamMember.Read.All
      Channel.ReadBasic.All DeviceManagementManagedDevices.Read.All AuditLog.Read.All
      UserAuthenticationMethod.Read.All" ;;
    people) echo "User.ReadWrite.All User-PasswordProfile.ReadWrite.All GroupMember.ReadWrite.All
      User.RevokeSessions.All User.DeleteRestore.All Device.ReadWrite.All" ;;
    files) echo "Files.ReadWrite.All Sites.Read.All" ;;
    mail) echo "MailboxSettings.ReadWrite ExchangeMessageTrace.Read.All" ;;
    teams) echo "TeamMember.ReadWrite.All TeamSettings.ReadWrite.All ChannelSettings.ReadWrite.All Team.Create" ;;
    send) echo "Mail.Send" ;;
    signin) echo "UserAuthenticationMethod.ReadWrite.All" ;;
    groups) echo "Group.ReadWrite.All" ;;
    roles) echo "RoleManagement.ReadWrite.Directory" ;;
  esac
}

# ---- The same in both setup scripts, from here ----

ACTION=setup    # setup or remove
PARTS=""        # what incentru may do, as words separated by spaces
NEW_SECRET=no   # yes: make another key or secret although there is one
TMP=""          # a folder only this user can read, deleted at the end
SHOWN=no        # yes once the block with the secret has been shown
ANSWER=""
EARLIER_PARTS="" # what an earlier run allowed
MAIL_FROM=""     # the address incentru sends email as
MAIL_ADDRESS="^[A-Za-z0-9.!#\$%&*+/=?^_\`{|}~'-]+@[A-Za-z0-9.-]+\$"

say() { printf '%s\n' "$@"; }

# Says why the script stops, then stops it.
fail() {
  printf '\nStopped: %s\n' "$1" >&2
  shift
  [ $# -eq 0 ] || printf '%s\n' "$@" >&2
  exit 1
}

# Shows what the last command answered, for the errors this script has no words for.
show_error() { sed 's/^/    /' "$TMP/err" >&2; }

# Asks a question and puts the answer in ANSWER, without the spaces around it.
ask() {
  printf '%s ' "$1"
  IFS=$' \t' read -r ANSWER || fail "there was no answer. Nothing more was done."
}

confirm() {
  ask "$1 [y/N]"
  case $ANSWER in y | Y | yes | Yes | YES) return 0 ;; *) return 1 ;; esac
}

need_commands() {
  local command
  for command in "$@"; do
    command -v "$command" >/dev/null || fail "this needs the command $command, which isn't installed here."
  done
}

# Whether a word is in a list of words.
has() {
  local word=$1 item
  shift
  # shellcheck disable=SC2048  # the lists are meant to fall apart into words
  for item in $*; do [ "$item" != "$word" ] || return 0; done
  return 1
}

# Sorts parts into the order of the menu, once each, with "look" always there.
tidy_parts() {
  local part out=""
  for part in $PART_NAMES; do
    if [ "$part" = look ] || has "$part" "$*"; then out="$out $part"; fi
  done
  echo "${out# }"
}

# Sets PARTS from the words after --parts.
set_parts() {
  local part words=${1//,/ }
  for part in $words; do
    has "$part" "$PART_NAMES" || fail "there is no part called \"$part\". The parts are: $PART_NAMES."
  done
  PARTS=$(tidy_parts "$words")
}

# Asks what incentru may do. $1 is what an earlier run was given; those parts stay.
choose_parts() {
  local before=$1 part number count words
  if [ -n "$PARTS" ]; then
    PARTS=$(tidy_parts "$PARTS $before")
    return
  fi
  say "" "What may incentru do?" ""
  number=0
  for part in $PART_NAMES; do
    number=$((number + 1))
    say "  $number  $(part_text "$part")"
  done
  count=$number
  say ""
  [ -z "$before" ] || say "Chosen before, and kept: ${before// /, }."
  while true; do
    ask "Type the numbers, such as 1 2, or press Enter for ${before:-only looking}:"
    words=""
    for number in ${ANSWER//,/ }; do
      case $number in
        [1-9]) if [ "$number" -gt "$count" ]; then words=wrong; break; fi ;;
        *) words=wrong; break ;;
      esac
      words="$words $(echo "$PART_NAMES" | cut -d' ' -f"$number")"
    done
    [ "$words" = wrong ] || break
    say "Type only numbers from 1 to $count."
  done
  PARTS=$(tidy_parts "$words $before")
}

# Asks which address incentru sends email as, and puts it in MAIL_FROM. The pattern is the one
# incentru has for its field "Send email as".
choose_sender() {
  say "" "incentru sends email as one mailbox of your organisation. Give the mailbox's own address, not" \
    "another name for it."
  while true; do
    ask "Address to send email as, such as reports@example.org:"
    if [[ $ANSWER =~ $MAIL_ADDRESS ]]; then break; fi
    say "That isn't an e-mail address."
  done
  MAIL_FROM=$ANSWER
}

# Makes the folder for the secret: in memory where the system has such a place, readable only by
# this user, and deleted however the script ends.
make_tmp() {
  umask 077
  trap cleanup EXIT
  trap 'exit 130' INT
  trap 'exit 143' TERM HUP
  TMP=$(mktemp -d /dev/shm/incentru.XXXXXXXX 2>/dev/null) ||
    TMP=$(mktemp -d "${TMPDIR:-/tmp}/incentru.XXXXXXXX")
}

cleanup() {
  local status=$?
  trap - EXIT
  trap '' INT TERM HUP
  if [ -n "$TMP" ]; then
    [ "$SHOWN" = yes ] || remove_unseen_secret || true
    rm -rf -- "$TMP"
  fi
  exit "$status"
}

# Runs a command that may need a moment because something was made just before. $1 is what the
# error says when waiting helps; any other error ends the wait. The answer goes to $TMP/out.
patiently() {
  local pattern=$1 pause
  shift
  for pause in 3 5 10 20 30 60 0; do
    if "$@" >"$TMP/out" 2>"$TMP/err"; then return 0; fi
    grep -qiE "$pattern" "$TMP/err" || return 1
    [ "$pause" != 0 ] || return 1
    say "  Not ready yet, trying again in $pause seconds." >&2
    sleep "$pause"
  done
}

# Shows $TMP/block, the text the person pastes into incentru. No value may hold a space or a line
# break, so that a line the terminal cut in two can be joined again.
show_block() {
  local secret=$1
  if [ "$(grep -cvE '^(-----.*-----|[a-z_]+: [^[:space:]]+)$' "$TMP/block")" != 0 ]; then
    fail "a value has a space in it, so the block would not paste well. Nothing was shown."
  fi
  say "" "Copy everything from the first dashed line to the last, and paste it into incentru." ""
  cat "$TMP/block"
  SHOWN=yes
  say ""
  if [ "$secret" = no ]; then return; fi
  say "The block holds a secret: whoever has it can do everything you allowed above." \
    "Don't mail it or save it in a file. It can't be shown again."
  ask "Press Enter once you have pasted it, to clear the screen:"
  printf '\033[H\033[2J\033[3J'
  say "Done."
}

# ---- The same in both setup scripts, up to here ----

ACCOUNT=""      # who is signed in to az
TENANT=""       # the directory's ID
CLIENT_ID=""    # the app registration's client ID
OBJECT_ID=""    # its ID in Microsoft Graph
GIVEN_APP=no    # yes with --app
KEY_ID=""       # the ID of the secret made in this run
PRINCIPAL_ID="" # the ID of the app's entry under Enterprise applications
ONE_MAILBOX=no  # yes when Exchange allows sending, from one mailbox, and not the permission Mail.Send
PERMISSIONS=""  # the permissions the app asks for, as words
GROWN_PARTS=""  # parts an earlier run allowed, which need more permissions now

usage() { sed -n '5,25s/^# \{0,1\}//p' "$0"; }

read_arguments() {
  while [ $# -gt 0 ]; do
    case $1 in
      remove) ACTION=remove ;;
      --parts) [ $# -gt 1 ] || fail "--parts needs a list, such as look,people."; set_parts "$2"; shift ;;
      --app) [ $# -gt 1 ] || fail "--app needs a client ID."; CLIENT_ID=$2; GIVEN_APP=yes; shift ;;
      --new-secret) NEW_SECRET=yes ;;
      -h | --help) usage; exit 0 ;;
      *) fail "I don't know \"$1\"." "Run it with --help to see what it takes." ;;
    esac
    shift
  done
  if [ "$GIVEN_APP" = yes ] && ! [[ $CLIENT_ID =~ ^[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}$ ]]; then
    fail "\"$CLIENT_ID\" isn't a client ID."
  fi
}

# What Microsoft says about something that isn't there.
NOT_THERE='does not exist|not found|NotFound'

# Calls Microsoft Graph: graph METHOD PATH [FILE WITH THE BODY]. The answer goes to standard output.
graph() {
  if [ $# -gt 2 ]; then
    az rest --method "$1" --url "$GRAPH/$2" --headers Content-Type=application/json --body "@$3" --output json
  else
    az rest --method "$1" --url "$GRAPH/$2" --output json
  fi
}

# Reads from Microsoft Graph into a file, or stops with $3.
graph_read() {
  graph get "$1" >"$2" 2>"$TMP/err" || { show_error; fail "$3"; }
}

find_account() {
  local cloud
  az account show --output json >"$TMP/out" 2>"$TMP/err" ||
    fail "you aren't signed in to Microsoft." "Run: az login --allow-no-subscriptions" "Then run this script again."
  TENANT=$(jq -r '.tenantId // ""' "$TMP/out")
  ACCOUNT=$(jq -r '.user.name // ""' "$TMP/out")
  cloud=$(jq -r '.environmentName // "AzureCloud"' "$TMP/out")
  [ -n "$TENANT" ] || fail "az didn't say which directory you are signed in to."
  [ "$cloud" = AzureCloud ] || fail "this script is only for the worldwide Microsoft cloud, and you are signed in to $cloud." \
    "Follow the steps without the script instead."
}

show_tenant() {
  local name
  name=$(graph get "organization?\$select=displayName" 2>/dev/null | jq -r '.value[0].displayName // ""') || name=""
  say "You are signed in as $ACCOUNT, in the directory ${name:+$name, }$TENANT."
}

# The name of the app on standard input. Its maker chose it, so nothing in it may steer the terminal.
app_name() { jq -r '.displayName // ""' | tr -d '[:cntrl:]'; }

# Shows an app's age, its secrets and certificates, and its owners. Whoever owns the app or holds a
# secret can use everything it is allowed, so the person has to know them.
describe_app() {
  local object=$1 app=$2 owners="" unread=no path
  jq -r '"      made on \((.createdDateTime // "?")[:10]), client ID \(.appId)",
    "      secrets and certificates: \((.passwordCredentials // []) + (.keyCredentials // []) | length)"
    + ((.passwordCredentials // []) | map(.startDateTime[:10]) | sort | if . == [] then "" else ", the last secret from \(last)" end)' <<<"$3"
  for path in "applications/$object/owners" "servicePrincipals(appId='$app')/owners" \
    "applications/$object/federatedIdentityCredentials"; do
    if graph get "$path" >"$TMP/out" 2>"$TMP/err"; then
      owners="$owners$(jq -r --arg me "$ACCOUNT" '.value[]? | .userPrincipalName // .displayName // .name // .id
        | select(ascii_downcase != ($me | ascii_downcase)) | "\(.) "' "$TMP/out" | tr -d '[:cntrl:]')"
    elif ! grep -qiE "$NOT_THERE" "$TMP/err"; then
      unread=yes
    fi
  done
  # The entry under Enterprise applications can have secrets of its own.
  if graph get "servicePrincipals(appId='$app')?\$select=passwordCredentials,keyCredentials" >"$TMP/out" 2>"$TMP/err"; then
    jq -r '(.passwordCredentials // []) + (.keyCredentials // []) | length | select(. > 0)
      | "      secrets and certificates of its entry under Enterprise applications: \(.)"' "$TMP/out"
  elif ! grep -qiE "$NOT_THERE" "$TMP/err"; then
    unread=yes
  fi
  [ -z "$owners" ] || say "      others who can use it: $owners"
  [ "$unread" = no ] || say "      (this account may not see everyone who can use it)"
}

# Finds the app of an earlier run by its tag, and asks before using it.
find_app() {
  local count number=0 app
  if [ "$GIVEN_APP" = yes ]; then
    graph_read "applications(appId='$CLIENT_ID')" "$TMP/app" "this directory has no app with the client ID $CLIENT_ID that you may see."
    OBJECT_ID=$(jq -r .id "$TMP/app")
    say "" "The app $(app_name <"$TMP/app"):"
    describe_app "$OBJECT_ID" "$CLIENT_ID" "$(cat "$TMP/app")"
    return
  fi
  graph_read "applications?\$filter=tags/any(t:t eq '$TAG')" "$TMP/apps" "Microsoft didn't list the app registrations."
  count=$(jq '.value | length' "$TMP/apps")
  [ "$count" != 0 ] || return 0
  say "" "An earlier run of this script left:"
  while [ "$number" -lt "$count" ]; do
    app=$(jq -c ".value[$number]" "$TMP/apps")
    number=$((number + 1))
    say "  $number  $(app_name <<<"$app")"
    describe_app "$(jq -r .id <<<"$app")" "$(jq -r .appId <<<"$app")" "$app"
  done
  while true; do
    if [ "$ACTION" = remove ]; then
      ask "Which one? Type its number:"
    else
      say "Use one only if you know it, and know everyone who can use it."
      ask "Type its number, or n to make a new one:"
      case $ANSWER in n | N) return 0 ;; esac
    fi
    case $ANSWER in
      "" | *[!0-9]* | ?????*) ;;
      *) if [ "$ANSWER" -ge 1 ] && [ "$ANSWER" -le "$count" ]; then break; fi ;;
    esac
    say "Type a number from 1 to $count."
  done
  jq ".value[$ANSWER - 1]" "$TMP/apps" >"$TMP/app"
  OBJECT_ID=$(jq -r .id "$TMP/app")
  CLIENT_ID=$(jq -r .appId "$TMP/app")
}

# Reads the names and IDs of Microsoft Graph's permissions, so none is written down here.
read_permission_ids() {
  graph_read "servicePrincipals(appId='$GRAPH_APP')?\$select=id,appRoles" "$TMP/graph" \
    "Microsoft didn't list the permissions there are."
}

# Stops when Microsoft doesn't have one of the chosen permissions in this directory.
check_permissions_exist() {
  local name
  for name in $PERMISSIONS; do
    jq -e --arg name "$name" 'any(.appRoles[]; .value == $name)' "$TMP/graph" >/dev/null ||
      fail "Microsoft has no permission called $name in this directory." \
        "Get the newest version of this script, or leave out the part that needs it."
  done
}

# The parts whose permissions the app asks for already.
parts_of_app() {
  local part name whole parts="" asked
  asked=$(asked_permissions)
  for part in $PART_NAMES; do
    whole=yes
    for name in $(part_permissions "$part"); do has "$name" "$asked" || whole=no; done
    [ "$whole" = no ] || parts="$parts $part"
  done
  [ -z "$parts" ] || tidy_parts "$parts"
}

# The parts the app was given before they needed as much as now. "look" isn't among them, because it is
# always completed.
grown_parts() {
  local part first asked out=""
  asked=$(asked_permissions)
  for part in $PART_NAMES; do
    if [ "$part" = look ] || has "$part" "$EARLIER_PARTS"; then continue; fi
    read -r first _ <<<"$(part_permissions "$part")"
    if has "$first" "$asked"; then out="$out $part"; fi
  done
  echo "${out# }"
}

# The names of the Graph permissions the app asks for now.
asked_permissions() {
  jq -r --arg graph "$GRAPH_APP" --slurpfile roles "$TMP/graph" '
    [.requiredResourceAccess[]? | select(.resourceAppId == $graph) | .resourceAccess[] | select(.type == "Role") | .id] as $ids
    | $roles[0].appRoles[] | select(.id as $id | $ids | index($id)) | .value' "$TMP/app"
}

# What the app asks for besides the chosen permissions, one on each line.
other_permissions() {
  local name part why
  for name in $(asked_permissions); do
    if has "$name" "$PERMISSIONS"; then continue; fi
    why=""
    for part in $GROWN_PARTS; do
      if has "$name" "$(part_permissions "$part")"; then why="  (from $part, chosen before)"; fi
    done
    say "      $name$why"
  done
  jq -r --arg graph "$GRAPH_APP" --slurpfile roles "$TMP/graph" '
    .requiredResourceAccess[]? | .resourceAppId as $app | .resourceAccess[]
    | select($app != $graph or .type != "Role" or (.id as $id | any($roles[0].appRoles[]; .id == $id) | not))
    | "      \(.type) \(.id) of the application \($app)"' "$TMP/app"
}

wanted_permissions() {
  local part
  for part in $PARTS; do
    if [ "$part" = send ] && [ "$ONE_MAILBOX" = yes ]; then continue; fi
    part_permissions "$part"
  done | tr -s ' \n' '\n' | awk 'NF && !seen[$0]++' | tr '\n' ' ' | sed 's/ $//'
}

# The app's whole permission list: everything it asks for already, and the chosen permissions.
write_permission_list() {
  jq -n --arg graph "$GRAPH_APP" --arg names "$PERMISSIONS" --slurpfile app "$TMP/app" --slurpfile roles "$TMP/graph" '
    ($names | split(" ")) as $names
    | ($app[0].requiredResourceAccess // []) as $before
    | [$roles[0].appRoles[] | select(.value as $value | $names | index($value)) | {id, type: "Role"}] as $chosen
    | {requiredResourceAccess: (
        [$before[] | select(.resourceAppId != $graph)]
        + [{resourceAppId: $graph,
            resourceAccess: ([$before[] | select(.resourceAppId == $graph) | .resourceAccess[]] + $chosen | unique_by([.id, .type]))}])}' \
    >"$TMP/access"
}

# What Microsoft says about something made a moment ago.
NOT_READY="$NOT_THERE"'|does not reference a valid|try again|ServiceUnavailable|TooManyRequests|concurrent'

make_app() {
  echo '{}' >"$TMP/app"
  write_permission_list
  jq --arg tag "$TAG" '. + {displayName: "incentru", signInAudience: "AzureADMyOrg", tags: [$tag]}' "$TMP/access" >"$TMP/body"
  say "Making the app registration incentru."
  graph post applications "$TMP/body" >"$TMP/app" 2>"$TMP/err" || {
    show_error
    fail "Microsoft didn't make the app registration." \
      "Your account needs the role Application Developer, Application Administrator or higher."
  }
  OBJECT_ID=$(jq -r .id "$TMP/app")
  CLIENT_ID=$(jq -r .appId "$TMP/app")
}

add_permissions() {
  write_permission_list
  if [ "$(jq -cS '[.requiredResourceAccess[].resourceAccess[].id] | sort' "$TMP/access")" = \
    "$(jq -cS '[.requiredResourceAccess[]?.resourceAccess[].id] | sort' "$TMP/app")" ]; then
    say "The app asks for these permissions already."
    return
  fi
  say "Adding the permissions to the app."
  graph patch "applications/$OBJECT_ID" "$TMP/access" >"$TMP/out" 2>"$TMP/err" || {
    show_error
    fail "the app's permissions could not be changed." \
      "Your account has to own the app, or have the role Application Administrator or higher."
  }
}

# The app's entry under Enterprise applications, which holds what an administrator accepted.
make_service_principal() {
  if graph get "servicePrincipals(appId='$CLIENT_ID')?\$select=id" >"$TMP/out" 2>"$TMP/err"; then
    PRINCIPAL_ID=$(jq -r '.id // ""' "$TMP/out")
    return
  fi
  jq -n --arg id "$CLIENT_ID" '{appId: $id}' >"$TMP/body"
  patiently "$NOT_READY" graph post servicePrincipals "$TMP/body" || {
    show_error
    fail "the app was made, but not its entry under Enterprise applications. Run this script again in a few minutes."
  }
  PRINCIPAL_ID=$(jq -r '.id // ""' "$TMP/out")
}

# Makes the entry of Microsoft's own app that answers message traces, which has to be in the directory.
# Everything else works without it, so a refusal is only shown.
make_trace_principal() {
  if graph get "servicePrincipals(appId='$TRACE_APP')?\$select=id" >"$TMP/out" 2>"$TMP/err"; then return; fi
  say "Adding Microsoft's app for message traces to the directory."
  jq -n --arg id "$TRACE_APP" '{appId: $id}' >"$TMP/body"
  if graph post servicePrincipals "$TMP/body" >"$TMP/out" 2>"$TMP/err"; then
    say "  It can take some hours until incentru can follow messages."
    return
  fi
  show_error
  say "" "That didn't work, so incentru can't see where a message went yet. Everything else goes on. A Cloud" \
    "Application Administrator can add it later with this command:" "" \
    "az ad sp create --id $TRACE_APP" ""
}

# Makes the secret, unless there is one from this script that still works. Its name tells it from
# secrets that something else uses.
make_secret() {
  if [ "$NEW_SECRET" = no ] && jq -e 'any(.passwordCredentials[]?; .displayName == "incentru" and .endDateTime > (now | floor | todate))' "$TMP/app" >/dev/null; then
    say "The app has a secret called incentru already, so no new one is made."
    return
  fi
  say "Making a client secret."
  jq -n '{passwordCredential: {displayName: "incentru", endDateTime: (now + 365 * 86400 | floor | todate)}}' >"$TMP/body"
  if ! patiently "$NOT_READY" graph post "applications/$OBJECT_ID/addPassword" "$TMP/body"; then
    show_error
    if grep -qi 'as per assigned policy' "$TMP/err"; then
      fail "your organisation has a rule that forbids client secrets, or secrets that last a year." \
        "This script doesn't change that rule. An administrator can make an exception for the app" \
        "$CLIENT_ID: Microsoft Entra admin center, Enterprise applications, Application policies." \
        "Then run this script again: it goes on from here."
    fi
    fail "Microsoft didn't make the secret."
  fi
  mv "$TMP/out" "$TMP/secret"
  KEY_ID=$(jq -r .keyId "$TMP/secret")
}

# Deletes a secret that was made but never shown, because nobody could use it.
remove_unseen_secret() {
  [ -n "$KEY_ID" ] || return 0
  jq -n --arg id "$KEY_ID" '{keyId: $id}' >"$TMP/body"
  if graph post "applications/$OBJECT_ID/removePassword" "$TMP/body" >/dev/null 2>&1; then
    say "" "The secret made in this run was never shown, so it was deleted again." >&2
  else
    say "" "A secret was made but never shown. Delete the one with the ID $KEY_ID, under" \
      "Certificates & secrets of the app $CLIENT_ID." >&2
  fi
}

# The chosen permissions nobody has accepted yet.
missing_consent() {
  local path="servicePrincipals(appId='$CLIENT_ID')/appRoleAssignments?\$top=999"
  : >"$TMP/granted"
  while [ -n "$path" ]; do
    patiently "$NOT_READY" graph get "$path" || { show_error; fail "Microsoft didn't say which permissions were accepted."; }
    mv "$TMP/out" "$TMP/page"
    jq -r --slurpfile graph "$TMP/graph" '.value[] | select(.resourceId == $graph[0].id) | .appRoleId' "$TMP/page" >>"$TMP/granted"
    path=$(jq -r '.["@odata.nextLink"] // ""' "$TMP/page")
    path=${path#"$GRAPH/"}
  done
  jq -r --arg names "$PERMISSIONS" --rawfile granted "$TMP/granted" '
    ($granted | split("\n")) as $granted | ($names | split(" ")) as $names
    | .appRoles[] | select(.value as $value | $names | index($value))
    | select(.id as $id | $granted | index($id) | not) | .value' "$TMP/graph"
}

get_consent() {
  local missing name
  missing=$(missing_consent)
  if [ -z "$missing" ]; then
    say "An administrator has accepted all of these permissions already."
    return
  fi
  say "" "Now a Global Administrator or a Privileged Role Administrator accepts the permissions." \
    "Open this page, compare the list with the one above, and click Accept:" "" \
    "https://login.microsoftonline.com/$TENANT/adminconsent?client_id=$CLIENT_ID" "" \
    "After that Microsoft may show an error about a missing reply address. You can ignore it." \
    "The other way: https://entra.microsoft.com, App registrations, All applications, the app" \
    "$CLIENT_ID, API permissions, Grant admin consent."
  while true; do
    ask "Press Enter once that is done, to check it, or type go on:"
    case $ANSWER in "go on" | go | g) return 0 ;; esac
    missing=$(missing_consent)
    if [ -z "$missing" ]; then
      say "All permissions are accepted."
      return
    fi
    say "Not accepted yet:"
    for name in $missing; do say "  $name"; done
    say "It can take a minute to show here."
  done
}

# Asks who incentru sends email as, and whether the app may send only from that mailbox.
choose_sending() {
  choose_sender
  say "" "The permission Mail.Send would let the app send as anyone in your organisation. Exchange can" \
    "allow it for this one mailbox instead. That takes a few commands in PowerShell, which this" \
    "script shows at the end. An Exchange Administrator runs them."
  while true; do
    ask "Limit the app to this mailbox? [Y/n]"
    case $ANSWER in
      "" | y | Y | yes | Yes | YES) ONE_MAILBOX=yes; return ;;
      n | N | no | No | NO) ONE_MAILBOX=no; return ;;
    esac
    say "Type y or n."
  done
}

# Whether the app asks for Mail.Send, or an administrator accepted it. missing_consent has read what
# was accepted.
may_send_as_anyone() {
  local id
  if has Mail.Send "$(asked_permissions)"; then return 0; fi
  id=$(jq -r '.appRoles[] | select(.value == "Mail.Send") | .id' "$TMP/graph")
  grep -qxF -- "$id" "$TMP/granted"
}

# Shows how to allow sending from one mailbox in Exchange. In PowerShell a quote inside quotes is
# written twice.
show_mailbox_limit() {
  local mailbox=${MAIL_FROM//\'/\'\'}
  say "" "Now an Exchange Administrator allows the app to send email as $MAIL_FROM, and as nobody else." \
    "Open PowerShell, for example at https://shell.azure.com, and run these one at a time. On your own" \
    "computer they need Install-Module ExchangeOnlineManagement first. If one shows an error, solve" \
    "that before you run the next one:" "" \
    "Connect-ExchangeOnline" \
    "New-ServicePrincipal -AppId $CLIENT_ID -ObjectId $PRINCIPAL_ID -DisplayName incentru" \
    "\$id = (Get-Mailbox '$mailbox' -ErrorAction Stop).ExternalDirectoryObjectId; \$id" \
    "New-ManagementScope -Name 'incentru sends email' -RecipientRestrictionFilter \"ExternalDirectoryObjectId -eq '\$id'\"" \
    "New-ManagementRoleAssignment -App $PRINCIPAL_ID -Role 'Application Mail.Send' -CustomResourceScope 'incentru sends email'" "" \
    "The third one has to show an ID. Then test it, with this mailbox and with any other one:" "" \
    "Test-ServicePrincipalAuthorization -Identity $CLIENT_ID -Resource '$mailbox'" "" \
    "InScope has to be True for $MAIL_FROM and False for the other one." \
    "It takes 30 minutes to 2 hours until sending works; the test doesn't wait for that." \
    "If you ran the commands before, for this app and this mailbox, there is nothing to do. For another" \
    "mailbox or a new app: https://github.com/InCentru/integrations/blob/main/setup/README.md#send-email"
  if may_send_as_anyone; then
    say "" "This limit does nothing yet: the app $CLIENT_ID has the permission Mail.Send, which covers every" \
      "mailbox, and the two add up. This script never takes a permission away. To do it yourself, open" \
      "https://entra.microsoft.com, App registrations, All applications, the app, API permissions." \
      "At Mail.Send choose Revoke admin consent, then Remove permission."
  fi
}

make_block() {
  {
    say "----- incentru: microsoft_365, entra_id -----" "tenant_id: $TENANT" "client_id: $CLIENT_ID"
    [ -z "$KEY_ID" ] || jq -r '"client_secret: \(.secretText)"' "$TMP/secret"
    [ -z "$MAIL_FROM" ] || say "mail_from: $MAIL_FROM"
    say "----- end -----"
  } >"$TMP/block"
}

set_up() {
  local part name others
  say "This connects incentru to your Microsoft 365 and Entra ID."
  show_tenant
  confirm "Is this the right directory?" || {
    say "Nothing was changed. To use another: az login --allow-no-subscriptions --tenant DIRECTORY"
    return
  }
  read_permission_ids
  find_app
  if [ -n "$CLIENT_ID" ]; then
    EARLIER_PARTS=$(parts_of_app)
    GROWN_PARTS=$(grown_parts)
    [ -z "$GROWN_PARTS" ] || say "" "Allowed before: ${GROWN_PARTS// /, }. That stays as it is. incentru can do more there now: choose" \
      "it again to allow that too."
  fi
  choose_parts "$EARLIER_PARTS"
  if has send "$PARTS"; then choose_sending; fi
  PERMISSIONS=$(wanted_permissions)
  check_permissions_exist

  say "" "This is what will happen:"
  if [ -z "$CLIENT_ID" ]; then
    say "  - a new app registration called incentru, only for your directory"
  else
    say "  - the app $CLIENT_ID is used; it keeps the permissions it has"
  fi
  say "  - a client secret for it, valid for a year, unless it has one" \
    "  - an administrator accepts these Microsoft Graph permissions, on a Microsoft page:"
  for name in $PERMISSIONS; do say "      $name"; done
  ! has mail "$PARTS" || say "  - Microsoft's own app for message traces is added to your directory, unless it is there"
  if [ "$ONE_MAILBOX" = yes ]; then
    say "  - an Exchange Administrator allows the app to send email as $MAIL_FROM, with commands shown at the end"
  elif [ -n "$MAIL_FROM" ]; then
    say "    Mail.Send lets the app send email as anyone in your organisation, not only as $MAIL_FROM"
  fi
  if [ -n "$CLIENT_ID" ]; then
    others=$(other_permissions)
    [ -z "$others" ] || say "  - the app asks for these already, and accepting covers them too. If you don't know why, stop here:" "$others"
  fi
  say "With them incentru may:"
  for part in $PARTS; do say "  - $(part_text "$part")"; done
  say ""
  confirm "Go on?" || { say "Nothing was changed."; return; }

  if [ -z "$CLIENT_ID" ]; then make_app; else add_permissions; fi
  make_service_principal
  ! has mail "$PARTS" || make_trace_principal
  make_secret
  get_consent
  make_block
  if [ -n "$KEY_ID" ]; then
    show_block yes
    say "The secret stops working on $(jq -r '.endDateTime[:10]' "$TMP/secret"). Before that, run this script again with --new-secret."
  else
    show_block no
    say "The secret isn't in the block, because it can't be shown twice: keep the one incentru has. If" \
      "it is lost, run this script again with --new-secret."
  fi
  [ "$ONE_MAILBOX" = no ] || show_mailbox_limit
  say "" "Microsoft hides people's names in its reports of mailbox and OneDrive use. To see them, open" \
    "https://admin.microsoft.com, Settings, Org settings, Reports, and turn off" \
    "\"Display concealed user, group, and site names in all reports\"."
  ! has people "$PARTS" || say "" "To reset the password of an administrator, or to suspend or delete one, the app also needs a" \
    "directory role such as User Administrator. This script doesn't give it one."
}

remove() {
  say "This takes away what the setup script made."
  show_tenant
  find_app
  [ -n "$CLIENT_ID" ] || { say "There is nothing to remove: no app here has the tag $TAG."; return; }
  if ! jq -e --arg tag "$TAG" '.tags // [] | index($tag)' "$TMP/app" >/dev/null; then
    say "" "This script didn't make the app $CLIENT_ID, so it takes nothing away. To do it yourself, open" \
      "https://entra.microsoft.com, App registrations, All applications, the app. Delete its secret" \
      "called incentru and the permissions you no longer want, or the whole app."
    return
  fi
  say "" "This deletes the app $(app_name <"$TMP/app") with its secrets and permissions." \
    "incentru can't reach your Microsoft 365 and Entra ID after that. For 30 days it can be brought" \
    "back, under App registrations, Deleted applications."
  ask "Type the client ID $CLIENT_ID to delete it:"
  [ "$ANSWER" = "$CLIENT_ID" ] || { say "That isn't the client ID. Nothing was deleted."; return; }
  graph delete "applications/$OBJECT_ID" >"$TMP/out" 2>"$TMP/err" || {
    show_error
    fail "the app could not be deleted."
  }
  say "Deleted."
}

main() {
  read_arguments "$@"
  need_commands az jq
  make_tmp
  find_account
  if [ "$ACTION" = remove ]; then remove; else set_up; fi
}

main "$@"
