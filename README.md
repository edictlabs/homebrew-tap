# Edict Labs Homebrew tap

Homebrew formulas for the `edict` CLI by [Edict Labs](https://edictlabs.ai).
The source and releases live in
[edictlabs/edict-cli](https://github.com/edictlabs/edict-cli).

## Install

    brew install edictlabs/tap/edict

This works on macOS and Linux, on Apple silicon, Intel and arm64. Check it
with `edict version`.

## Upgrade

    brew update
    brew upgrade edict

## Release candidates

To try a release candidate before it ships:

    brew install edictlabs/tap/edict-rc

`edict-rc` installs the same `edict` command, so only one of the two can be
installed at a time. Run `brew uninstall edict-rc` before going back to
`edict`.

`edict-rc` only moves when a new release candidate ships. Once the stable
release is out, switch back to `edict` to keep getting updates.

## How this tap is updated

Nobody edits these formulas by hand. When edict-cli publishes a release, the
release bot (`edictlabs-release-bot`) writes the formula from that release's
`SHA256SUMS` and commits it here. A stable release updates
`Formula/edict.rb`; a release candidate updates `Formula/edict-rc.rb`.
Homebrew checks every download against the sha256 in the formula before it
installs anything.

To check a download against the release's signed build provenance as well,
see "Verify a release" in the
[edict-cli README](https://github.com/edictlabs/edict-cli#verify-a-release).

