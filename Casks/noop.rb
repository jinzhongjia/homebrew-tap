cask "noop" do
  version "1.2.0"
  sha256 "5c3297a281c8e6ada64aeceeabe2b1de439b1fa6f542ffbb5b24070b487be179"

  url "https://github.com/huacnlee/noop/releases/download/v#{version}/noop-macos-arm64.zip"
  name "Noop"
  desc "Your own AI team"
  homepage "https://huacnlee.github.io/noop/"

  livecheck do
    url "https://github.com/huacnlee/noop"
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Noop.app"

  # The app is only ad-hoc signed, so Gatekeeper rejects it while quarantined.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "Noop.app"],
        chdir:          ".",
        writable_paths: ["Noop.app"],
        writable_base:  :appdir
  end
end
