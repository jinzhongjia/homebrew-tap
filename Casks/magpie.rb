cask "magpie" do
  version "0.1.5417"

  on_arm do
    sha256 "64bd6a5b26d7d4cd7357767db8d064df6ee9d166652a341638bace6bd2a592cd"

    url "https://github.com/yetone/magpie/releases/download/v#{version}/magpie-darwin-arm64.zip"
  end
  on_intel do
    sha256 "fcb3f734ce55f1df28af2e2bd36e87d8e0fc1e6417dfd3ee53058285fd51f088"

    url "https://github.com/yetone/magpie/releases/download/v#{version}/magpie-darwin-amd64.zip"
  end

  name "Magpie"
  desc "Use your AI subscriptions across coding agents"
  homepage "https://usemagpie.ai/"

  livecheck do
    url "https://github.com/yetone/magpie"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "magpie.app"
end
