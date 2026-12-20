# jinzhongjia/homebrew-tap

Homebrew formulae and casks:

- [zig-analyzer](https://github.com/jinzhongjia/zig-analyzer), a Zig language server (formula)
- [TailRemote](https://github.com/LewisOrton/tailremote), a browser-based remote desktop host over Tailscale or LAN (cask)
- [NX2Apple](https://github.com/LNPANDY/NX2Apple), a build frontend for porting Switch games to Apple silicon (cask)

## zig-analyzer

```sh
brew install jinzhongjia/tap/zig-analyzer
brew upgrade zig-analyzer
```

The formula installs the ReleaseSafe build of the latest release on macOS and Linux (x86_64 and aarch64). zig-analyzer needs Zig 0.17.0 or 0.17.1 in `PATH`.

`Formula/zig-analyzer.rb` is written by `zig build homebrew-formula` (`tools/homebrew_formula.zig`) in the zig-analyzer repository, and the release workflow there commits it for each release. Change the tool, not the formula.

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
