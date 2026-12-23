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
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.4/noop-v1.4.4-darwin-arm64.tar.gz"
      sha256 "65f4b987f145ecbb23ab5128a1c588840e75356f7dd7a6e8ce083d47e1bd40a1"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.4/noop-v1.4.4-darwin-x64.tar.gz"
      sha256 "5eac12c8f7468e7be182c812c0c0d0cc811fe214705c7871b7f6a7b5e8fb4fbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.4/noop-v1.4.4-linux-arm64.tar.gz"
      sha256 "9a861aeac9bf7a9f27ee21cc1c747b9310972d6648b4ddce6b2bd82498adc158"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.4/noop-v1.4.4-linux-x64.tar.gz"
      sha256 "c46b471f878c3803ddc24c625c547801ab106bc1d0d1a64cf924358b4d9b8575"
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
