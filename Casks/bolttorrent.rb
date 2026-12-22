cask "bolttorrent" do
  arch arm: "arm64", intel: "x86_64"

  version "2.6.0"
  sha256 arm:   "b59100cf17fedaa5bc94f11a93825e1c204aa6e02653ab10e3d31191f6674e97",
         intel: "6e2f8d51ab6b3a0172fa8f1a7ebc1e8cf133cf0075f3d2bbbb737be21ee4f810"

  url "https://github.com/Piwqust/BoltTorrent/releases/download/v#{version}/bolttorrent-macos-#{arch}.dmg"
  name "BoltTorrent"
  desc "BitTorrent client with qBittorrent-compatible Web API"
  homepage "https://github.com/Piwqust/BoltTorrent"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "BoltTorrent.app"
  binary "#{appdir}/BoltTorrent.app/Contents/MacOS/bolttorrent"

  # The app is only ad-hoc signed and not notarized, so Gatekeeper rejects it while quarantined.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "BoltTorrent.app"],
        chdir:          ".",
        writable_paths: ["BoltTorrent.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Application Support/BoltTorrent",
    "~/Library/Caches/dev.bolttorrent.app",
    "~/Library/Preferences/dev.bolttorrent.app.plist",
    "~/Library/Saved Application State/dev.bolttorrent.app.savedState",
  ]
end
