# Security

## Reporting a vulnerability

Please do not report security problems in public issues or pull requests.

Use GitHub's private vulnerability reporting for this repository (**Security → Report a vulnerability**).
Include the integration and its version, what an attacker can do, and steps to reproduce it. We will
confirm that we received the report, keep you informed while we work on it, and credit you in the
release notes unless you ask us not to.

A problem in incentru itself, rather than in one integration, belongs in
[incentru's security policy](https://github.com/InCentru/incentru/blob/main/SECURITY.md).

## Supported versions

Only the latest release of each integration receives security fixes. A release found to be unsafe is
withdrawn: it stays listed in the index, and incentru warns about it and no longer installs it.

## What a release guarantees

Every release is signed by the marketplace key, whose public half is built into incentru. incentru
refuses a release whose signature, document or bundle does not check out.
[Integration releases](https://github.com/InCentru/incentru/blob/main/docs/integration-releases.md)
describes what is signed and how to check a release by hand.
