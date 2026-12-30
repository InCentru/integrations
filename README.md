# incentru integrations

Integrations for [incentru](https://github.com/InCentru/incentru): each one teaches incentru how to
work with one system (a directory, a help desk, a chat tool and so on). Every integration here is
versioned, tested against fixtures and, where a system can run in a container, against real
versions of it, and released with a signature that incentru checks before it installs anything.

Browse them in the marketplace: <https://marketplace.incentru.com>.

An integration is a [declarative module](https://github.com/InCentru/incentru/blob/main/docs/connector-language.md)
or a [WebAssembly module](https://github.com/InCentru/incentru/blob/main/docs/wasm-connectors.md),
and nothing else: no native programs, no scripts, no external servers. Installing one never runs
code of its own outside incentru's sandbox. The scripts in [setup/](setup/README.md) aren't part of
any integration: an administrator can choose to run one to connect a system with less typing.

## Install an integration

```sh
incentru integrations search [<words>]      # what is available
incentru integrations install <key>          # the latest release, e.g. incentru integrations install keycloak
incentru integrations install <key>@<version>
incentru integrations update [<key> | --all]
incentru integrations list
incentru integrations remove <key>
```

Without a network connection, download a release's `.tar.gz`, `.release.json` and `.sig` from the
[releases](https://github.com/InCentru/integrations/releases) into one directory and run
`incentru integrations install <key>-<version>.tar.gz`.

## Layout

```
integrations/<key>/
  connector.json     the module
  logo.svg           its mark; source and licence in LOGOS.md
  README.md          what it does; the part below the marker is generated
  CHANGELOG.md       one "## <version>" section per release
  compat.json        the system, the versions it is tested against live, the API its fixtures follow
  tests/*.json       fixtures: one call each, against a local server
  tests/live/*.json  live scenarios: steps against a real system
more-tests/<key>/     fixtures that don't fit in a release, which holds at most 200 files; run by scripts/more-tests.sh
systems/<setup>/     start.sh and stop.sh: start a system in a container for the live scenarios
setup/               scripts an administrator runs to connect a system; never packed in a release
scripts/             the commands the workflows run, to run them locally too
incentru.version     the incentru version every test and release uses
withdrawn.json       releases that should no longer be installed
```

## Add or change an integration

1. Change `connector.json` (see [Write a connector](https://github.com/InCentru/incentru/blob/main/docs/write-a-connector.md)).
2. Raise its `version`, and add a `## <version>` section to `CHANGELOG.md` saying what changed for the
   people who use it. A change to what ships without a new version fails the checks.
3. Add or update fixtures and live scenarios: every action must be called by at least one.
4. If the system runs in a container, list the versions to test in `compat.json`:

   ```json
   {
     "system": "Keycloak",
     "live": {"setup": "keycloak", "versions": [{"version": "26.8.2", "image": "quay.io/keycloak/keycloak:26.8.2"}]},
     "fixtures": {"api": "Admin REST"}
   }
   ```

   A version known not to work stays listed with `"expect": "fail"`, so the report shows it.
5. Update the README: `integrations readme integrations/<key>`.

## Test an integration

Install the tools at the version this repository uses (needs Go):

```sh
scripts/install-tools.sh
```

Then:

```sh
incentru connector test --require-coverage integrations/<key>   # fixtures and coverage
integrations readme -check integrations/<key>                    # the README is up to date
scripts/check-forms.sh <key>                                     # every input has a short label
integrations lint -base origin/main                              # versions and changelogs
scripts/test-live.sh <key> [<version>]                           # live scenarios, needs docker
scripts/check-setup.sh                                           # the setup scripts, needs shellcheck
```

The live scenarios create and delete objects; they run only against the containers that
`systems/<setup>/start.sh` starts.

## How releases work

When a change that raises an integration's version reaches `main`:

1. The release workflow tests the integration again: its fixtures, and its live scenarios against
   every version in `compat.json`.
2. It packs the release (the bundle and the release document, with the test results) and waits
   for a maintainer to approve the `marketplace` environment.
3. After the approval, it packs the release again from the same commit, signs it only if it is
   identical to the one tested, and publishes it under the tag `<key>/v<version>`.
4. It publishes a new signed index at
   `https://github.com/InCentru/integrations/releases/download/index/index.json`.

A release is never replaced: a fix is a new version. To stop a release from being installed, add it
to `withdrawn.json`; the next index marks it withdrawn.

## Trust

Releases and the index are signed with the marketplace key, whose public half is built into incentru.
incentru refuses a release whose signature, document or bundle does not check out.
[Integration releases](https://github.com/InCentru/incentru/blob/main/docs/integration-releases.md)
describes what a release holds, what is signed, and how to check one by hand.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Security problems: [SECURITY.md](SECURITY.md).

## License

[Apache-2.0](LICENSE).
