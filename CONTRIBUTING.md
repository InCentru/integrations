# Contributing

Thanks for wanting to help. This page covers what we accept, how to send it and the agreement we need
from you.

## What we accept

- **Fixes** to an integration, with a fixture or a live scenario that fails before the fix.
- **New actions** and better error handling in an existing integration.
- **More system versions** tested live, in `compat.json`.
- **New integrations**, declarative or WebAssembly. Open an issue first, so that we can agree on the
  system and the actions before you start.

An integration is a [declarative module](https://github.com/InCentru/incentru/blob/main/docs/connector-language.md)
or a [WebAssembly module](https://github.com/InCentru/incentru/blob/main/docs/wasm-connectors.md) and
nothing else: no native programs, no scripts, no external servers. The scripts in
[setup/](setup/README.md) are for an administrator to run by choice, and no release holds them;
`scripts/check-setup.sh` tests them.

## Contributor License Agreement

We can only merge a contribution after its author has signed the InCentru Contributor License Agreement
(CLA). The CLA lets the project use and relicense your contribution while you keep the copyright to it.
You sign once, and it covers your later contributions too.

Read the agreement in [CLA.md](CLA.md). To sign it, add a comment with the text that CLA.md gives to
your pull request; a check named `cla` records it and passes once every author of the pull request's
commits has signed. Link each commit to your GitHub account by using an email address that the account
lists.

## Sending a change

1. Fork the repository and create a branch from `main`.
2. Keep the change focused: one integration per pull request.
3. When the change touches what ships (`connector.json`, the logo, a WebAssembly module's source or
   `build.json`), raise the version in `connector.json` and add a `## <version>` section to the
   integration's `CHANGELOG.md` that says, in plain words, what changed for the people using it.
   A new or changed logo is a single colour drawn in `currentColor`, taken from
   [Simple Icons](https://simpleicons.org) or the owner's own brand kit where its terms allow naming
   the product, and needs a row in [LOGOS.md](LOGOS.md) with its source and licence.
4. Run the checks (see [Test an integration](README.md#test-an-integration)) and update the README:

   ```sh
   integrations readme integrations/<key>
   ```

5. Describe what the change does and how you tested it.

## Integration rules

- Report failures with the typed error that fits (`invalid_input`, `not_found`, `conflict`,
  `permission_denied`, `rate_limited`, `transient`, `permanent`, `unreachable`, `timeout`).
- Mark every action that changes the system, and every destructive one, in its flags.
- Mark every field that holds a secret as secret, and never put a secret in an action's output.
- Give every input a `title`, the label a person sees on the form: one to four words, at most 40
  characters. Add `x-help` where the label is not enough and `x-options` to name the values of an
  `enum`. [The form of an action](https://github.com/InCentru/incentru/blob/main/docs/connector-contract.md#the-form-of-an-action)
  lists them all. `scripts/check-forms.sh` checks the labels.
- Every action needs a fixture or a live scenario: the checks run with `--require-coverage`.
- Fixtures and scenarios use invented data only (Example Org, `example.org`, invented people) and
  dummy secrets.
- A live scenario creates its objects with names that contain `${run}`, and deletes them in `cleanup`.

## Translations

The incentru Client shows an integration's text in the person's language when the integration
carries a translation, and in English otherwise. The translations go in `connector.json`, under
`translations`: one catalog per language code (`ro`), each mapping an English text of the
module to the same text in that language. A module with translations says `"language": 4`.
[Translations](https://github.com/InCentru/incentru/blob/main/docs/connector-language.md#translations)
lists which texts are translated and the rules a catalog must meet.

- The key is the English text exactly as it is in the module. When you change an English text,
  change its key and its translation in every catalog too.
- Keep every `{placeholder}`, such as `{system}`, in the translation.
- Keep the system's own menu, page and button names as they are written in English, such as
  `Settings → Developer settings`: the person's system may not show them in their language.
  Translate the sentence around them.
- Keep example values (`ada@example.org`, `https://example.org`) and product names as they are.
- `integrations lint` lists every text a catalog does not translate yet, and every translation
  whose English text is gone. It must report nothing for a change to be accepted.
- A new language may add its catalog to every integration in one pull request, so the gallery
  shows one language. The Client must speak the language too; see
  [Translating the Client](https://github.com/InCentru/incentru/blob/main/docs/translate.md).

## Security problems

Do not open a public issue for a vulnerability. Follow [SECURITY.md](SECURITY.md).
