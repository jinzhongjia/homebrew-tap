cask "nex" do
  version "0.4.0"
  sha256 "ac0c5480dd0ea843a1f02215e8dc2ae298ab4977622f0a8b4b7d79b8403ef12a"

  url "https://github.com/huacnlee/nex/releases/download/v#{version}/Nex-#{version}-macos-aarch64.tar.gz"
  name "Nex"
  desc "Cross-platform terminal with persistent sessions, tabs and splits"
  homepage "https://github.com/huacnlee/nex"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Nex.app"

  # The app is only ad-hoc signed, so Gatekeeper rejects it while quarantined.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "Nex.app"],
        chdir:          ".",
        writable_paths: ["Nex.app"],
        writable_base:  :appdir
  end

  uninstall quit: "com.huacnlee.nex"

  zap trash: [
    "~/.config/nex",
    "~/Library/Application Support/nex",
    "~/Library/Caches/com.huacnlee.nex",
    "~/Library/HTTPStorages/com.huacnlee.nex",
    "~/Library/Preferences/com.huacnlee.nex.plist",
    "~/Library/Saved Application State/com.huacnlee.nex.savedState",
  ]

  caveats <<~EOS
    Programs keep running in the background session server (nexd) after the window closes,
    so quitting or uninstalling the app does not end them. Stop it first with:
      /Applications/Nex.app/Contents/MacOS/nexd --stop
  EOS
end
