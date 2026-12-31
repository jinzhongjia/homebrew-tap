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
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.13/noop-v1.4.13-darwin-arm64.tar.gz"
      sha256 "2960bc54ac264d20dd5bf8f5d64d5f17be0dddcb30c98d9878924455a829e816"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.13/noop-v1.4.13-darwin-x64.tar.gz"
      sha256 "07ae7f4e5c1ac81562eaee6c434dd9a5b3e38c3a5f2b492f243c5a4e83634689"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.13/noop-v1.4.13-linux-arm64.tar.gz"
      sha256 "5ebb348f40c69e503b30eb261277749d3b7177197d51a3c664fbf5fc55b7f834"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.13/noop-v1.4.13-linux-x64.tar.gz"
      sha256 "4b4163bb7d960655b7a8a31bc3f37f6f9e8c1cbb21484643ccafdacf8acc290f"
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
