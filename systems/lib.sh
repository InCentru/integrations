# Copyright 2026 The InCentru owners
# SPDX-License-Identifier: Apache-2.0
#
# Helpers for the start scripts: a free local port, the optional container label, and waiting.

# free_port prints a TCP port on 127.0.0.1 that nothing listens on.
free_port() {
  python3 -c 'import socket; s = socket.socket(); s.bind(("127.0.0.1", 0)); print(s.getsockname()[1])'
}

# label_args prints the docker run arguments for CONTAINER_LABEL, if it is set.
label_args() {
  if [ -n "${CONTAINER_LABEL:-}" ]; then
    printf -- '--label\n%s\n' "$CONTAINER_LABEL"
  fi
}

# wait_for <seconds> <description> <command...> runs the command every two seconds until it succeeds,
# and fails when the time is up.
wait_for() {
  local limit=$1 what=$2
  shift 2
  local deadline=$((SECONDS + limit))
  until "$@" >/dev/null 2>&1; do
    if [ "$SECONDS" -ge "$deadline" ]; then
      echo "$what did not answer within ${limit}s" >&2
      return 1
    fi
    sleep 2
  done
}

# Prints a random password. It starts with a letter so that a tool given it as a separate argument
# (--password "$password") never reads it as an option.
random_password() {
  python3 -c 'import secrets; print("p" + secrets.token_urlsafe(18))'
}
