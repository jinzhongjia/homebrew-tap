# jinzhongjia/homebrew-tap

Homebrew formulae and casks:

- [zig-analyzer](https://github.com/jinzhongjia/zig-analyzer), a Zig language server (formula)
- [noop](https://github.com/jinzhongjia/noop), the daemon and CLI of a Noop agent fleet (formula)
- [Noop](https://github.com/jinzhongjia/noop), the macOS client of a Noop fleet (cask `noop-app`)
- [Nex](https://github.com/huacnlee/nex), a cross-platform terminal with persistent sessions, tabs and splits (cask)
- [TailRemote](https://github.com/LewisOrton/tailremote), a browser-based remote desktop host over Tailscale or LAN (cask)
- [BoltTorrent](https://github.com/Piwqust/BoltTorrent), a BitTorrent client with a qBittorrent-compatible Web API (cask)
- [NX2Apple](https://github.com/LNPANDY/NX2Apple), a build frontend for porting Switch games to Apple silicon (cask)

## zig-analyzer

```sh
brew install jinzhongjia/tap/zig-analyzer
brew upgrade zig-analyzer
```

The formula installs the ReleaseSafe build of the latest release on macOS and Linux (x86_64 and aarch64). zig-analyzer needs Zig 0.17.0 or 0.17.1 in `PATH`.

`Formula/zig-analyzer.rb` is written by `zig build homebrew-formula` (`tools/homebrew_formula.zig`) in the zig-analyzer repository, and the release workflow there commits it for each release. Change the tool, not the formula.

## noop

```sh
brew install jinzhongjia/tap/noop
```

The daemon and CLI of [Noop](https://github.com/jinzhongjia/noop), one self-contained binary for macOS and Linux (x86_64 and arm64). Join a machine with `noop init`, then run the daemon in the background with `brew services start noop` (Noop registers no service of its own); after `brew upgrade noop`, run `brew services restart noop`, which waits for running tasks. Setup is in the repository's `docs/deploy.md`. To bump the formula, edit `version` and the four `sha256` values in `Formula/noop.rb` from the release's `SHA256SUMS`.

## Noop (app)

```sh
brew install --cask jinzhongjia/tap/noop-app
```

Apple silicon only, macOS 14 or later. The app is ad-hoc signed and not notarized, so the cask strips the quarantine attribute after install. It does not update itself: update with `brew upgrade --cask noop-app`. To bump the cask, edit `version` and `sha256` in `Casks/noop-app.rb`.

## Nex

```sh
brew install --cask jinzhongjia/tap/nex
```

Apple silicon only, macOS 14 or later. Upstream ships an ad-hoc signed, not notarized app, so the cask strips the quarantine attribute after install. The app updates itself; `brew upgrade --cask nex` also works. Programs keep running in the `nexd` session server after the window closes, so uninstalling does not end them (`Nex.app/Contents/MacOS/nexd --stop` does). To bump the cask by hand, run `brew bump-cask-pr --version <new> jinzhongjia/tap/nex` or edit `version` and `sha256` in `Casks/nex.rb`; the macOS archive's checksum is in the release's `SHA256SUMS`.

## TailRemote

```sh
brew install --cask jinzhongjia/tap/tailremote
```

Apple silicon only, macOS 13 or later. The cask downloads the DMG from the GitHub release and links the CLI as `tailremote`. The app updates itself (`tailremote update`); to bump the cask by hand, edit `version` and `sha256` in `Casks/tailremote.rb`. Upstream releases are per platform, so a new tag may carry an unchanged macOS DMG (v2.3.2 is a Windows hotfix and ships the same DMG as v2.3.1); the cask follows the latest tag to keep livecheck green.

## NX2Apple

```sh
brew install --cask jinzhongjia/tap/nx2apple
```

Apple silicon only, macOS 13 or later. Upstream ships an ad-hoc signed app, so the cask strips the quarantine attribute after install. The app updates itself; to bump the cask by hand, run `brew bump-cask-pr --version <new> jinzhongjia/tap/nx2apple` or edit `version` and `sha256` in `Casks/nx2apple.rb`.

## BoltTorrent

```sh
brew install --cask jinzhongjia/tap/bolttorrent
```

macOS 13 or later, Apple silicon or Intel (the cask picks the per-architecture DMG, not the universal one). Upstream ships an ad-hoc signed, not notarized app, so the cask strips the quarantine attribute after install. The app only tells you about new versions; update with `brew upgrade --cask bolttorrent`. The `bolttorrent` command (headless mode, `--help`) is linked into `PATH`. To bump the cask by hand, run `brew bump-cask-pr --version <new> jinzhongjia/tap/bolttorrent` or edit `version` and both `sha256` values in `Casks/bolttorrent.rb`.
