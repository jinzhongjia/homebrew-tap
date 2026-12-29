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
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.10/noop-v1.4.10-darwin-arm64.tar.gz"
      sha256 "72a3da01dca6ab919b23fd619135cc4b66d2e3f0e21de6af59f1eb26b9ab74fd"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.10/noop-v1.4.10-darwin-x64.tar.gz"
      sha256 "4f326f6d7d922bc166fcb8453a81624dd398987d3a3e1a0ec84f058177880999"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.10/noop-v1.4.10-linux-arm64.tar.gz"
      sha256 "a41d936a3f7e3440c5457339855cdaec4935cf6bac77282d5cd00b39e2eec04a"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.10/noop-v1.4.10-linux-x64.tar.gz"
      sha256 "6157cdd3701dfcd749368b10a68831128b658d4a6d6750421cb81bc0e1caef98"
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
