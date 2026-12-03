# jinzhongjia/homebrew-tap

Homebrew formulae and casks:

- [zig-analyzer](https://github.com/jinzhongjia/zig-analyzer), a Zig language server (formula)
- [NX2Apple](https://github.com/LNPANDY/NX2Apple), a build frontend for porting Switch games to Apple silicon (cask)
- [Magpie](https://github.com/yetone/magpie), an AI subscription gateway for coding agents (cask)
- [Noop](https://huacnlee.github.io/noop/), an AI team client (cask)

## zig-analyzer

```sh
brew install jinzhongjia/tap/zig-analyzer
brew upgrade zig-analyzer
```

The formula installs the ReleaseSafe build of the latest release on macOS and Linux (x86_64 and aarch64). zig-analyzer needs Zig 0.17.0 or 0.17.1 in `PATH`.

`Formula/zig-analyzer.rb` is written by `zig build homebrew-formula` (`tools/homebrew_formula.zig`) in the zig-analyzer repository, and the release workflow there commits it for each release. Change the tool, not the formula.

## NX2Apple

```sh
brew install --cask jinzhongjia/tap/nx2apple
```

Apple silicon only, macOS 13 or later. Upstream ships an ad-hoc signed app, so the cask strips the quarantine attribute after install. The app updates itself; to bump the cask by hand, run `brew bump-cask-pr --version <new> jinzhongjia/tap/nx2apple` or edit `version` and `sha256` in `Casks/nx2apple.rb`.

## Magpie

```sh
brew install --cask jinzhongjia/tap/magpie
```

Magpie supports macOS 12 or later on Apple silicon and Intel. The app updates itself; to bump the cask by hand, edit `version` and both architecture-specific `sha256` values in `Casks/magpie.rb`.

## Noop

```sh
brew install --cask jinzhongjia/tap/noop
```

Apple silicon only, macOS 14 or later. This installs the Noop client app; set up a Noop primary machine separately with the [upstream installer](https://huacnlee.github.io/noop/).
