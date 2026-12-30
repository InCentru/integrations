#!/usr/bin/env bash
# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Connects incentru to Google Workspace. Run it as an administrator, in Google Cloud Shell
# (https://shell.cloud.google.com) or in any terminal with gcloud, jq, curl and openssl.
#
#   bash incentru.sh                           set up, or add to an earlier setup
#   bash incentru.sh remove                    take away what this script made
#
#   --parts look,people,files,...              what incentru may do, without the menu: look, people,
#                                              files, mail, rooms, send, messages, roles,
#                                              licences
#   --project ID                               use this Google Cloud project instead of a new one
#   --new-key                                  make another key when there is one already
#   --help                                     show this text
#
# What it makes: one Google Cloud project, one service account in it called incentru, and one key
# for that account. It turns on the Google APIs the chosen parts need. It says what it is about to
# do and asks before doing it. It keeps no copy of the key: the key is shown once, at the end.
#
# One step can't be scripted: a super administrator allows the account in the Google Admin console.
# The script shows what to paste there, then checks it.
set -feuo pipefail

SCOPE=https://www.googleapis.com/auth/
DELEGATION_PAGE=https://admin.google.com/ac/owl/domainwidedelegation
LABEL=incentru-setup

PART_NAMES="look people files mail rooms send messages roles licences"

part_text() {
  case $1 in
    look) echo "Only look: people, groups, units, rooms, sign-ins and storage use. Always included." ;;
    people) echo "People: add, change, suspend and delete people, set passwords, change groups and units, sign people out, remove app passwords and connected apps, make backup codes and turn off 2-step verification." ;;
    files) echo "Files: read, change, share and hand over everyone's files and shared drives. Google has no smaller permission that lists them." ;;
    mail) echo "Mail settings: see and change forwarding, delegates and out-of-office. It can't read mail, but these settings decide who else gets it." ;;
    rooms) echo "Rooms and group settings: change rooms, see and change who can join and post in groups." ;;
    send) echo "Send email: send as an address you choose, for reports and alerts. Google can't limit this to one address: whoever has the key can send as anyone in your organisation." ;;
    messages) echo "Find and bin messages: find a message in the mailboxes you choose, move it to the bin and back. Google has no smaller permission for this: whoever has the key can read, change and send everyone's mail." ;;
    roles) echo "Administrator roles: see who has which, give them and take them away. Whoever has the key can make anyone an administrator." ;;
    licences) echo "Licences: see who has which, give, change and take them away. Giving one can cost money, and taking one away can delete data. Google has no permission that only looks." ;;
  esac
}

# The scopes of a part, without the common prefix. A scope that changes things replaces the
# ".readonly" one of the same name (see wanted_scopes).
part_scopes() {
  case $1 in
    look) echo "admin.directory.user.readonly admin.directory.group.readonly
      admin.directory.group.member.readonly admin.directory.orgunit.readonly
      admin.directory.resource.calendar.readonly
      admin.reports.audit.readonly admin.reports.usage.readonly" ;;
    people) echo "admin.directory.user admin.directory.group admin.directory.group.member
      admin.directory.orgunit admin.directory.user.security" ;;
    files) echo "drive admin.datatransfer" ;;
    mail) echo "gmail.settings.basic gmail.settings.sharing" ;;
    rooms) echo "admin.directory.resource.calendar apps.groups.settings" ;;
    send) echo "gmail.send" ;;
    messages) echo "gmail.modify" ;;
    roles) echo "admin.directory.rolemanagement" ;;
    licences) echo "apps.licensing" ;;
  esac
}

# The Google APIs a part needs.
part_apis() {
  case $1 in
    look | people | roles) echo "admin.googleapis.com" ;;
    files) echo "admin.googleapis.com drive.googleapis.com" ;;
    mail | send | messages) echo "gmail.googleapis.com" ;;
    rooms) echo "admin.googleapis.com groupssettings.googleapis.com" ;;
    licences) echo "admin.googleapis.com licensing.googleapis.com" ;;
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

ACCOUNT=""      # who is signed in to gcloud
PROJECT=""      # the Google Cloud project
OWN_PROJECT=no  # yes when this script made the project
NEW_PROJECT=no  # yes when it made it in this run
EMAIL=""        # the service account's address
CLIENT_ID=""    # the number the Admin console knows it by
SUBJECT=""      # the administrator incentru acts as
SCOPES=""       # the full scopes, as words

usage() { sed -n '5,22s/^# \{0,1\}//p' "$0"; }

read_arguments() {
  while [ $# -gt 0 ]; do
    case $1 in
      remove) ACTION=remove ;;
      --parts) [ $# -gt 1 ] || fail "--parts needs a list, such as look,people."; set_parts "$2"; shift ;;
      --project) [ $# -gt 1 ] || fail "--project needs a project ID."; PROJECT=$2; shift ;;
      --new-key) NEW_SECRET=yes ;;
      -h | --help) usage; exit 0 ;;
      *) fail "I don't know \"$1\"." "Run it with --help to see what it takes." ;;
    esac
    shift
  done
  case $PROJECT in *[!a-z0-9:.-]* | -*) fail "\"$PROJECT\" isn't a project ID." ;; esac
}

wanted_scopes() {
  local part scope all="" out=""
  for part in $PARTS; do all="$all $(part_scopes "$part")"; done
  for scope in $all; do
    case $scope in *.readonly) if has "${scope%.readonly}" "$all"; then continue; fi ;; esac
    out="$out $SCOPE$scope"
  done
  echo "${out# }"
}

wanted_apis() {
  local part
  { echo iam.googleapis.com; for part in $PARTS; do part_apis "$part" | tr ' ' '\n'; done; } | sort -u
}

find_account() {
  ACCOUNT=$(gcloud config get-value account 2>/dev/null) || true
  if [ -z "$ACCOUNT" ] || [ "$ACCOUNT" = "(unset)" ]; then
    fail "you aren't signed in to Google Cloud." "Run: gcloud auth login" "Then run this script again."
  fi
}

# Who, apart from the signed-in person, was given access to the project or to the service account.
# Whoever holds the account can use everything it is allowed, so the person has to know them.
others_with_access() {
  {
    gcloud projects get-iam-policy "$1" --format=json 2>/dev/null || echo '{"unreadable":true}'
    gcloud iam service-accounts get-iam-policy "incentru@$1.iam.gserviceaccount.com" \
      --project="$1" --format=json 2>/dev/null || echo '{}'
  } | jq -r --arg me "user:$ACCOUNT" '
      if .unreadable then "(this account may not see who has access)"
      else .bindings[]?.members[] | select(ascii_downcase != ($me | ascii_downcase)) end' | sort -u
}

describe_project() {
  local id=$1 made keys others
  made=$(gcloud projects describe "$id" --format='value(createTime)' 2>/dev/null) || made=""
  if keys=$(user_keys "incentru@$id.iam.gserviceaccount.com" "$id"); then
    keys=$(printf %s "$keys" | grep -c .) || true
  else
    keys="none that this account can see"
  fi
  say "      made on ${made%%T*}, keys of its incentru account: $keys"
  others=$(others_with_access "$id")
  [ -z "$others" ] || say "      others with access: $(echo "$others" | tr '\n' ' ')"
}

# Finds the project of an earlier run by its label, and asks before using it.
find_project() {
  local found id number=0 count
  if [ -n "$PROJECT" ]; then
    gcloud projects describe "$PROJECT" --format=json >"$TMP/out" 2>"$TMP/err" || {
      show_error
      fail "the project $PROJECT can't be opened with the account $ACCOUNT."
    }
    [ "$(jq -r --arg label "$LABEL" '.labels[$label] // ""' "$TMP/out")" != 1 ] || OWN_PROJECT=yes
    say "" "The project $PROJECT:"
    describe_project "$PROJECT"
    return
  fi
  gcloud projects list --filter="labels.$LABEL=1 AND lifecycleState=ACTIVE" --format='value(projectId)' \
    >"$TMP/projects" 2>"$TMP/err" || {
    show_error
    fail "Google Cloud didn't list your projects." \
      "If you have never used Google Cloud, open https://console.cloud.google.com once, accept the" \
      "terms, and run this script again."
  }
  found=$(cat "$TMP/projects")
  [ -n "$found" ] || return 0
  count=$(echo "$found" | grep -c .)
  say "" "An earlier run of this script left:"
  for id in $found; do
    number=$((number + 1))
    say "  $number  $id"
    describe_project "$id"
  done
  while true; do
    if [ "$ACTION" = remove ]; then
      ask "Which one? Type its number:"
    else
      say "Use one only if you know it, and know everyone who has access to it. Whoever manages the" \
        "folder or organisation it is in has access too, and isn't listed here."
      ask "Type its number, or n to make a new one:"
      case $ANSWER in n | N) return 0 ;; esac
    fi
    case $ANSWER in
      "" | *[!0-9]* | ?????*) ;;
      *) if [ "$ANSWER" -ge 1 ] && [ "$ANSWER" -le "$count" ]; then break; fi ;;
    esac
    say "Type a number from 1 to $count."
  done
  PROJECT=$(echo "$found" | sed -n "${ANSWER}p")
  OWN_PROJECT=yes
}

# The description this script gave the service account, such as "incentru-setup: look people".
# Fails when there is no such account, and stops when someone else made it.
read_account() {
  local description
  EMAIL="incentru@$PROJECT.iam.gserviceaccount.com"
  gcloud iam service-accounts describe "$EMAIL" --project="$PROJECT" --format=json \
    >"$TMP/account" 2>"$TMP/err" || return 1
  description=$(jq -r '.description // ""' "$TMP/account")
  case $description in
    "$LABEL: "*) EARLIER_PARTS=$(tidy_parts "${description#"$LABEL: "}") ;;
    *) fail "the project $PROJECT has a service account called incentru that this script didn't make." \
      "Use another project, or leave --project out to make a new one." ;;
  esac
}

user_keys() {
  gcloud iam service-accounts keys list --iam-account="$1" --project="$2" --managed-by=user \
    --format='value(name.basename())' 2>/dev/null
}

create_project() {
  PROJECT="incentru-$(openssl rand -hex 4)"
  say "Making the project $PROJECT."
  if ! gcloud projects create "$PROJECT" --name=incentru --labels="$LABEL=1" >"$TMP/out" 2>"$TMP/err"; then
    show_error
    fail "Google Cloud didn't make the project." \
      "If it mentions the terms of service, open https://console.cloud.google.com once, accept them," \
      "and run this script again." \
      "If it mentions a permission, your organisation lets only some people make projects: ask one of" \
      "them for an empty project and run this script again with --project and its ID."
  fi
  OWN_PROJECT=yes
  NEW_PROJECT=yes
}

# What Google says about something made a moment ago. A refused permission also passes by itself on
# a new project, but never on one that was there before.
not_ready() {
  local text='does not exist|not found|NOT_FOUND|has not been used|try again|UNAVAILABLE|INTERNAL|is being|concurrent'
  [ "$NEW_PROJECT" = no ] || text="$text|PERMISSION_DENIED|permission"
  echo "$text"
}

turn_on_apis() {
  local apis
  apis=$(wanted_apis)
  say "Turning on the Google APIs."
  # shellcheck disable=SC2086  # one word per API
  patiently "$(not_ready)" gcloud services enable $apis --project="$PROJECT" || {
    show_error
    fail "the Google APIs could not be turned on in $PROJECT."
  }
}

make_account() {
  if read_account; then
    if [ "$EARLIER_PARTS" != "$PARTS" ]; then
      gcloud iam service-accounts update "$EMAIL" --project="$PROJECT" --description="$LABEL: $PARTS" \
        >"$TMP/out" 2>"$TMP/err" || { show_error; fail "the service account could not be changed."; }
    fi
  else
    say "Making the service account incentru."
    patiently "$(not_ready)" gcloud iam service-accounts create incentru --project="$PROJECT" \
      --display-name=incentru --description="$LABEL: $PARTS" || {
      show_error
      fail "the service account could not be made in $PROJECT."
    }
    patiently "$(not_ready)" gcloud iam service-accounts describe "$EMAIL" --project="$PROJECT" --format=json || {
      show_error
      fail "Google Cloud made the service account but doesn't show it yet. Run this script again in a few minutes."
    }
    cp "$TMP/out" "$TMP/account"
  fi
  CLIENT_ID=$(jq -r '.oauth2ClientId // ""' "$TMP/account")
}

# Makes the key, unless there is one already.
make_key() {
  if [ "$NEW_SECRET" = no ] && [ -n "$(user_keys "$EMAIL" "$PROJECT")" ]; then
    say "The account has a key already, so no new one is made."
    return
  fi
  say "Making a key."
  if patiently "$(not_ready)" gcloud iam service-accounts keys create "$TMP/key.json" \
    --iam-account="$EMAIL" --project="$PROJECT"; then
    return
  fi
  rm -f "$TMP/key.json"
  if grep -qiE 'key creation is not allowed|disableServiceAccountKeyCreation' "$TMP/err"; then
    explain_key_policy
  fi
  show_error
  fail "Google Cloud didn't make the key." \
    "An account can have 10 keys. To see them, and delete those nobody uses:" \
    "  https://console.cloud.google.com/iam-admin/serviceaccounts?project=$PROJECT"
}

# The policies that block keys, of the two Google has, that are in force on the project.
key_policies() {
  local name found=""
  for name in iam.managed.disableServiceAccountKeyCreation iam.disableServiceAccountKeyCreation; do
    if gcloud org-policies describe "$name" --effective --project="$PROJECT" --format=json 2>/dev/null |
      jq -e 'any(.spec.rules[]?; .enforce == true)' >/dev/null 2>&1; then
      found="$found $name"
    fi
  done
  echo "${found:-iam.managed.disableServiceAccountKeyCreation iam.disableServiceAccountKeyCreation}"
}

# Tells how to allow keys in this project only. The script never changes a policy itself.
explain_key_policy() {
  local organisation name
  organisation=$(gcloud projects get-ancestors "$PROJECT" --format=json 2>/dev/null |
    jq -r '[.[] | select(.type == "organization") | .id][0] // ""') || organisation=""
  organisation=${organisation:-ORGANISATION_ID}
  show_error
  say "" "Your organisation doesn't allow keys for service accounts. Google sets this by itself for" \
    "organisations made since May 2024. incentru needs one key, so someone who manages the" \
    "organisation in Google Cloud has to allow keys in the project $PROJECT, and only there." \
    "This script doesn't change that rule for you. These commands do:" ""
  [ "$organisation" != ORGANISATION_ID ] || say "  # the ID of your organisation is in: gcloud organizations list"
  say "  gcloud organizations add-iam-policy-binding $organisation \\" \
    "    --member='user:$ACCOUNT' --role=roles/orgpolicy.policyAdmin --condition=None" \
    "  gcloud services enable orgpolicy.googleapis.com --project=$PROJECT"
  for name in $(key_policies); do
    say "  echo '{\"name\":\"projects/$PROJECT/policies/$name\",\"spec\":{\"rules\":[{\"enforce\":false}]}}' > policy.json" \
      "  gcloud org-policies set-policy policy.json --billing-project=$PROJECT"
  done
  say "" "It can take 15 minutes to work. Then run this script again: it goes on from here." \
    "Afterwards, take the role away again:" "" \
    "  gcloud organizations remove-iam-policy-binding $organisation \\" \
    "    --member='user:$ACCOUNT' --role=roles/orgpolicy.policyAdmin --condition=None"
  fail "keys aren't allowed in the project $PROJECT yet."
}

# Deletes a key that was made but never shown, because nobody could use it.
remove_unseen_secret() {
  local id
  [ -s "$TMP/key.json" ] || return 0
  id=$(jq -r .private_key_id "$TMP/key.json")
  if gcloud iam service-accounts keys delete "$id" --iam-account="$EMAIL" --project="$PROJECT" --quiet \
    >/dev/null 2>&1; then
    say "" "The key made in this run was never shown, so it was deleted again." >&2
  else
    say "" "The key $id was made but never shown. Delete it at" \
      "https://console.cloud.google.com/iam-admin/serviceaccounts?project=$PROJECT" >&2
  fi
}

choose_subject() {
  say "" "incentru acts as one administrator of your Google Workspace. That account needs the" \
    "administrator rights for what you chose."
  while true; do
    case $ACCOUNT in
      *@gmail.com | *.gserviceaccount.com) ask "Address of the administrator:" ;;
      *) ask "Address of the administrator, or Enter for $ACCOUNT:"; ANSWER=${ANSWER:-$ACCOUNT} ;;
    esac
    if [[ $ANSWER =~ ^[^[:space:]@]+@[^[:space:]@]+$ ]]; then break; fi
    say "That isn't an e-mail address."
  done
  SUBJECT=$ANSWER
}

show_delegation() {
  local list=${SCOPES// /,}
  say "" "Now the one step only a super administrator can do, in the Google Admin console:" "" \
    "  1. Open $DELEGATION_PAGE" \
    "  2. Click Add new. If this client ID is listed already, click Edit on it instead." \
    "  3. Client ID:" "" "$CLIENT_ID" "" \
    "  4. OAuth scopes, all on one line:" "" "$list" "" \
    "  5. Click Authorise." "" \
    "This link may fill the form in for you. Compare it with the above before you click Authorise:" \
    "$DELEGATION_PAGE?clientIdToAdd=$CLIENT_ID&clientScopeToAdd=$(jq -rn --arg list "$list" '$list | @uri')&overwriteClientId=true" "" \
    "Your organisation may ask a second super administrator to approve it."
}

base64url() { openssl base64 -A | tr '+/' '-_' | tr -d '='; }

# The account incentru acts as when it uses a scope: the sender for sending, or the administrator.
account_for() {
  case $1 in "${SCOPE}gmail.send") echo "$MAIL_FROM" ;; *) echo "$SUBJECT" ;; esac
}

# Asks Google for access with one scope, as incentru will. Prints "ok" or what Google answered. The
# signed request and the answer stay in $TMP: both give access.
try_scope() {
  local now account
  account=$(account_for "$1")
  now=$(date +%s)
  {
    printf '{"alg":"RS256","typ":"JWT"}' | base64url
    printf .
    jq -cj --arg subject "$account" --arg scope "$1" --argjson now "$now" '{iss: .client_email,
      sub: $subject, scope: $scope, aud: "https://oauth2.googleapis.com/token", iat: $now,
      exp: ($now + 300)}' "$TMP/key.json" | base64url
  } >"$TMP/unsigned"
  {
    printf 'grant_type=urn%%3Aietf%%3Aparams%%3Aoauth%%3Agrant-type%%3Ajwt-bearer&assertion='
    cat "$TMP/unsigned"
    printf .
    openssl dgst -sha256 -sign "$TMP/key.pem" -binary "$TMP/unsigned" | base64url
  } >"$TMP/request"
  if ! curl -sS --max-time 30 --data "@$TMP/request" -o "$TMP/token" \
    https://oauth2.googleapis.com/token 2>"$TMP/err"; then
    echo "no answer: $(tr '\n' ' ' <"$TMP/err")"
  else
    jq -r 'if .access_token then "ok" else "\(.error // "unknown"): \(.error_description // "")" end' \
      "$TMP/token" 2>/dev/null || echo "an answer that isn't JSON"
  fi
  rm -f "$TMP/token" "$TMP/request" "$TMP/unsigned"
}

# Tries each scope until all work or the person goes on without them.
check_scopes() {
  local scope answer missing pause
  if [ ! -s "$TMP/key.json" ]; then
    ask "Press Enter once that is done:"
    say "Checking it takes the key, which only incentru has now. Test the connection in incentru."
    return
  fi
  jq -r .private_key "$TMP/key.json" >"$TMP/key.pem"
  ask "Press Enter once that is done, to check it:"
  while true; do
    missing=0
    for scope in $SCOPES; do
      answer=$(try_scope "$scope")
      for pause in 5 10 15 30; do
        # A key that was just made is not known everywhere at once.
        case $answer in invalid_grant:*[Ss]ignature* | invalid_grant:*"account not found"*) ;; *) break ;; esac
        sleep "$pause"
        answer=$(try_scope "$scope")
      done
      case $answer in
        ok) say "  works    $scope" ;;
        unauthorized_client:* | access_denied:*) missing=$((missing + 1)); say "  not yet  $scope" ;;
        invalid_grant:*)
          if [ "$scope" = "${SCOPE}gmail.send" ]; then
            say "" "Google doesn't accept $MAIL_FROM as an account to send email from: ${answer#*: }"
            choose_sender
            continue 2
          fi
          say "" "Google doesn't accept $SUBJECT as the administrator: ${answer#*: }"
          choose_subject
          continue 2
          ;;
        *) missing=$((missing + 1)); say "  not yet  $scope" "           Google answered $answer" ;;
      esac
    done
    [ "$missing" != 0 ] || return 0
    say "" "$missing of the scopes don't work yet. Usually that takes a few minutes after you click" \
      "Authorise, sometimes up to a day. If it stays, compare the client ID and the scopes at" \
      "$DELEGATION_PAGE"
    ask "Press Enter to check again, or type go on:"
    case $ANSWER in "go on" | go | g) return 0 ;; esac
  done
}

make_block() {
  {
    say "----- incentru: google_workspace -----"
    if [ -s "$TMP/key.json" ]; then
      # Every space becomes \u0020, which is the same JSON.
      printf 'service_account_json: '
      jq -c . "$TMP/key.json" | sed 's/ /\\u0020/g'
    fi
    say "subject: $SUBJECT" "scopes: ${SCOPES// /,}"
    [ -z "$MAIL_FROM" ] || say "mail_from: $MAIL_FROM"
    say "----- end -----"
  } >"$TMP/block"
}

set_up() {
  local scope part
  say "This connects incentru to your Google Workspace. You are signed in as $ACCOUNT."
  find_project
  [ -z "$PROJECT" ] || read_account || true
  choose_parts "$EARLIER_PARTS"
  SCOPES=$(wanted_scopes)

  say "" "This is what will happen:"
  if [ -z "$PROJECT" ]; then
    say "  - a new Google Cloud project called incentru, which costs nothing"
  else
    say "  - the project $PROJECT is used"
  fi
  say "  - these Google APIs are turned on in it: $(wanted_apis | tr '\n' ' ')" \
    "  - a service account called incentru and one key for it, unless they are there" \
    "  - you allow the account these scopes, in the Google Admin console:"
  for scope in $SCOPES; do say "      $scope"; done
  say "With them incentru may:"
  for part in $PARTS; do say "  - $(part_text "$part")"; done
  say ""
  confirm "Go on?" || { say "Nothing was changed."; return; }

  [ -n "$PROJECT" ] || create_project
  turn_on_apis
  make_account
  make_key
  if [ -z "$CLIENT_ID" ] && [ -s "$TMP/key.json" ]; then CLIENT_ID=$(jq -r '.client_id // ""' "$TMP/key.json"); fi
  [ -n "$CLIENT_ID" ] || fail "Google Cloud didn't give the client ID of $EMAIL. Run this script again in a few minutes."
  choose_subject
  if has send "$PARTS"; then choose_sender; fi
  show_delegation
  check_scopes
  make_block
  if [ -s "$TMP/key.json" ]; then
    show_block yes
    say "To see or delete the account's keys: https://console.cloud.google.com/iam-admin/serviceaccounts?project=$PROJECT"
  else
    show_block no
    say "The key isn't in the block, because it can't be shown twice: keep the one incentru has. If it" \
      "is lost, run this script again with --new-key."
  fi
}

remove() {
  local others
  say "This takes away what the setup script made. You are signed in as $ACCOUNT."
  find_project
  [ -n "$PROJECT" ] || {
    say "There is nothing to remove: no project of yours has the label $LABEL." \
      "If you set up with --project, add --project and its ID here too."
    return
  }
  if ! read_account; then
    CLIENT_ID=""
    [ "$OWN_PROJECT" = yes ] || {
      show_error
      fail "the project $PROJECT has no service account called incentru, or $ACCOUNT may not see it."
    }
  else
    CLIENT_ID=$(jq -r '.oauth2ClientId // ""' "$TMP/account")
  fi

  if [ "$OWN_PROJECT" = yes ]; then
    # Another service account means that the project is used for something else too.
    gcloud iam service-accounts list --project="$PROJECT" --format='value(email)' >"$TMP/out" 2>"$TMP/err" || {
      show_error
      fail "Google Cloud didn't say what else is in the project $PROJECT, so nothing was deleted."
    }
    others=$(grep -vxF "$EMAIL" "$TMP/out") || true
    if [ -n "$others" ]; then
      say "" "The project $PROJECT has other service accounts, so it is used for more than incentru:" "$others" \
        "Only the incentru account is deleted; the project stays."
      OWN_PROJECT=no
      [ -n "$CLIENT_ID" ] || fail "there is no incentru account in it."
    fi
  fi

  say ""
  if [ "$OWN_PROJECT" = yes ]; then
    say "This deletes the whole project $PROJECT, with everything in it."
  else
    say "This deletes the service account $EMAIL with its keys. The project $PROJECT stays."
  fi
  say "incentru can't reach your Google Workspace after that. For 30 days it can be brought back."
  ask "Type the project ID to delete it:"
  [ "$ANSWER" = "$PROJECT" ] || { say "That isn't the project ID. Nothing was deleted."; return; }

  if [ "$OWN_PROJECT" = yes ]; then
    gcloud projects delete "$PROJECT" --quiet >"$TMP/out" 2>"$TMP/err" || {
      show_error
      fail "the project could not be deleted."
    }
  else
    gcloud iam service-accounts delete "$EMAIL" --project="$PROJECT" --quiet >"$TMP/out" 2>"$TMP/err" || {
      show_error
      fail "the service account could not be deleted."
    }
  fi
  say "Deleted."
  [ -z "$CLIENT_ID" ] || say "" "One thing is left, which only a super administrator can delete: at" \
    "$DELEGATION_PAGE" "delete the entry with the client ID $CLIENT_ID."
}

main() {
  read_arguments "$@"
  need_commands gcloud jq curl openssl
  export CLOUDSDK_CORE_DISABLE_PROMPTS=1  # only this script asks questions
  make_tmp
  find_account
  if [ "$ACTION" = remove ]; then remove; else set_up; fi
}

main "$@"
