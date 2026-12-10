# Test systems

Each directory here starts one system in a container for the live scenarios, the same way on a
laptop and in the workflows:

- `start.sh <image> <env-file> [<version>]` starts the image, waits until it answers, sets it up
  (users, tokens, sample data), and writes the `NAME=value` lines the scenarios read with `${NAME}`
  to `<env-file>`. `<version>` is the `version` from `compat.json`; a setup that installs something
  into the image, such as a WordPress plugin, installs that version, and the others ignore it.
- `stop.sh` removes the container.

The container listens on 127.0.0.1 only, on a free port. When `CONTAINER_LABEL` is set (for
example `CONTAINER_LABEL=purpose=tests`), the container carries that label.

`scripts/test-live.sh <key> [<version>]` runs an integration's live scenarios against each version
in its `compat.json`.
