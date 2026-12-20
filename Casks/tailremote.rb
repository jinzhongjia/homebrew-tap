cask "tailremote" do
  version "2.3.2"
  sha256 "1b9c770a60566e049d33e1d172cf115b6634c6695780d3c6abb69734fa30864f"

  url "https://github.com/LewisOrton/tailremote/releases/download/v#{version}/TailRemote-arm64.dmg"
  name "TailRemote"
  desc "Browser-based remote desktop host over Tailscale or LAN"
  homepage "https://tailremote.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "TailRemote.app"
  binary "#{appdir}/TailRemote.app/Contents/MacOS/TailRemote", target: "tailremote"

  caveats <<~EOS
    To reach this Mac outside your LAN, install Tailscale and sign in:
      brew install --cask tailscale-app

    LAN or other VPNs (EasyTier, WireGuard) need no Tailscale; use the LAN / VPN tab.
  EOS
end
