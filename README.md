# Homebrew Tap

Install command-line tools from this Homebrew tap.

## Contents

- [Formulae](#formulae)
- [Install Memoria](#install-memoria)
- [Upgrade Memoria](#upgrade-memoria)
- [Install uah](#install-uah)
- [Release model](#release-model)

## Formulae

| Formula | Description |
| --- | --- |
| [Memoria](Formula/memoria.rb) | Keeps project documentation connected to the code it explains. |
| [uah](Formula/uah.rb) | Terminal coding agent that works like Codex, built on unreal-agent. |

## Install Memoria

Memoria keeps project documentation connected to the code it explains. It turns code changes into a focused documentation review queue for people and coding agents.

Install Memoria:

```sh
brew install viktordanov/tap/memoria
```

Upgrade to the newest published version:

```sh
brew update
brew upgrade memoria
```

Remove Memoria:

```sh
brew uninstall memoria
```

## Upgrade Memoria

The formula installs Memoria 0.10.0 on macOS Ventura or newer.
The [changelog](https://github.com/viktordanov/rs-memoria/blob/v0.10.0/CHANGELOG.md#0100---2026-12-26) lists the changes.

0.10.0 asks for fewer reviews, lets a pull request fail only for the documents that it touched, and removes the `Stop` hook.
It changes no state, configuration, token, or saved-artifact format.

1. If you installed the `Stop` hook, run `memoria agent hook uninstall --target <claude|codex>` before you upgrade.
2. Update CI to 0.10.0 first. Then upgrade the executable with `brew upgrade memoria`.
3. Upgrade each installed local agent skill with `memoria agent upgrade --target <claude|codex>`. Its text changed.

From 0.8.x, first follow the [0.9.0 migration notes](https://github.com/viktordanov/rs-memoria/blob/v0.10.0/CHANGELOG.md#migration-to-090).
Keep your committed review history.

Known limits: the evidence budget can silently omit hunks, including with `--details` (OBS001).
A preview test remains sensitive to Git background maintenance; CI disables automatic maintenance (OBS002).
The macOS archives are cross-compiled on Linux. The Apple Silicon archive passed the acceptance checks on a Mac. The Intel archive and the Homebrew installation were not run for this release.

## Install uah

uah is a terminal coding agent that works like Codex. Its source is [uagent-harness](https://github.com/viktordanov/uagent-harness).

```sh
brew install viktordanov/tap/uah
codex login     # uah uses your ChatGPT login
uah doctor      # checks the setup
```

The formula installs the macOS or Linux binary for your CPU from the uagent-harness GitHub release, checks its SHA-256, and installs bash, zsh, and fish completions.

## Release model

The formula supports Apple Silicon and Intel Macs. It selects the correct native binary and verifies its SHA-256 checksum during installation.

The [Memoria source repository](https://github.com/viktordanov/rs-memoria) is public.
This public tap contains the Homebrew formula, versioned macOS binaries, checksums, and MIT license.

Next: invoke `memoria --version` after installation.
