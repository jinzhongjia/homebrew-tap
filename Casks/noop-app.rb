cask "noop-app" do
  version "1.4.9"
  sha256 "e931afd6d3cfdfdd75f97b9f0cb30f9dc19c2509d52c4e70c593fa9f05e9b06a"

  url "https://github.com/jinzhongjia/noop/releases/download/v#{version}/noop-desktop-v#{version}-macos-arm64.dmg"
  name "Noop"
  desc "Client for a Noop fleet of AI coding agents"
  homepage "https://github.com/jinzhongjia/noop"

  livecheck do
    url :url
    strategy :github_latest
  end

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

  zap trash: [
    "~/Library/Application Support/dev.noop.app",
    "~/Library/Caches/dev.noop.app",
    "~/Library/HTTPStorages/dev.noop.app",
    "~/Library/Preferences/dev.noop.app.plist",
  ]
end
