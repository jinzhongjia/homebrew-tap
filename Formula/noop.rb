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
      url "https://github.com/jinzhongjia/noop/releases/download/v1.3.4/noop-v1.3.4-darwin-arm64.tar.gz"
      sha256 "7b33da7d55aff5dee29064ada90939ee8169356787767103e164fb09c49359e4"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.3.4/noop-v1.3.4-darwin-x64.tar.gz"
      sha256 "18a8500db84bd8b13be9a08e341c98542f6c8e7578836385f3553d79628df922"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.3.4/noop-v1.3.4-linux-arm64.tar.gz"
      sha256 "2346d385efdf7424ba7720d9b34956017c3b42c472156c2721a8f5fc3044637b"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.3.4/noop-v1.3.4-linux-x64.tar.gz"
      sha256 "15d43eb61ca7f8cb5a31d71c1c97aa5663c070173c5b1481c97a749cd13ba2a6"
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
