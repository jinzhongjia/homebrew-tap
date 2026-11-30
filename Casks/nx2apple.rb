cask "nx2apple" do
  version "1.5.2"
  sha256 "0e0d9c3ff22cceafd9b81ed28baca473397b3ea8e957213717075dbbd34b3611"

  url "https://github.com/LNPANDY/NX2Apple/releases/download/v#{version}/NX2Apple-macOS-arm64.zip"
  name "NX2Apple"
  desc "Build frontend for porting Nintendo Switch games to Apple silicon"
  homepage "https://lnpandy.github.io/NX2Apple/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "NX2Apple.app"

  # The app is only ad-hoc signed, so Gatekeeper rejects it while quarantined.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "NX2Apple.app"],
        chdir:          ".",
        writable_paths: ["NX2Apple.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Application Support/NS Port Builder",
    "~/Library/Application Support/NX2Apple",
    "~/Library/Application Support/nxnative",
    "~/Library/Caches/NX2Apple",
    "~/Library/Preferences/org.nxnative.NSPortBuilder.plist",
    "~/Library/Saved Application State/org.nxnative.NSPortBuilder.savedState",
  ]
end
