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
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.11/noop-v1.4.11-darwin-arm64.tar.gz"
      sha256 "1dbefd231b94c76b09ebff014273e2e39a850c25ee6d628a895d0d9e360313f9"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.11/noop-v1.4.11-darwin-x64.tar.gz"
      sha256 "81cab2018e0f3d29cd4f6655c600da608408f51e47b7f127a9010456ef571c78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.11/noop-v1.4.11-linux-arm64.tar.gz"
      sha256 "0d9ecd9b5b329583bba5e65a1a28008089374c83979778ac657cf04f29297f05"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.11/noop-v1.4.11-linux-x64.tar.gz"
      sha256 "0d58732f1f98ca554d054b18fa22b33bbb49b41305102b82bd6166ac85388fc7"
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
