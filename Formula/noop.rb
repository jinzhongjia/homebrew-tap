class Noop < Formula
  desc "Daemon and CLI that runs a fleet of AI coding agents for one owner"
  homepage "https://github.com/jinzhongjia/noop"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.7/noop-v1.4.7-darwin-arm64.tar.gz"
      sha256 "ed390e54d597cdf45b6c8ae20abdea2d181e6e9d23fbd2ae4a689d401b55cc39"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.7/noop-v1.4.7-darwin-x64.tar.gz"
      sha256 "39eaa7d5b6ab4826e69245532be32dc666f4161f42db09af46bda2acdba76aa7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.7/noop-v1.4.7-linux-arm64.tar.gz"
      sha256 "689e695f4a815357149b2daf1170a320c491e9d8d72da3d484dd682074911794"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.7/noop-v1.4.7-linux-x64.tar.gz"
      sha256 "4f397486c8955301e7cbae65401de9239c32dd3bab964db60a8d054fcaf16459"
    end
  end

  def install
    bin.install "noop"
  end

  service do
    run [opt_bin/"noop", "run"]
    keep_alive true
    # stopping lets running agents finish (SIGTERM drains them); an agent run takes up to 60 minutes
    stop_timeout 5400
    process_type :background
    nice 5
    extra_path = %w[.local/bin .cargo/bin .bun/bin .local/share/mise/shims].map { |d| "#{Dir.home}/#{d}" }
    environment_variables PATH: [std_service_path_env, *extra_path].join(":")
    log_path "#{Dir.home}/.noop/data/logs/daemon.log"
    error_log_path "#{Dir.home}/.noop/data/logs/daemon.log"
  end

  def caveats
    <<~EOS
      Join this machine to your Worker first:
        noop init --primary https://<your Worker> --token <HUB_TOKEN>   # a worker: noop init https://<your Worker>
      Then run the daemon in the background, at every login:
        brew services start noop
      After `brew upgrade noop`, run `brew services restart noop` (it waits for running tasks).
      On Linux, `loginctl enable-linger` keeps it running with nobody logged in.
      Setup: https://github.com/jinzhongjia/noop/blob/main/docs/deploy.md
    EOS
  end

  test do
    assert_match "noop v#{version}", shell_output("#{bin}/noop --version")
  end
end
