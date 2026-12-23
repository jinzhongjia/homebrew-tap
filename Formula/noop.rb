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
      url "https://github.com/jinzhongjia/noop/releases/download/v1.3.3/noop-v1.3.3-darwin-arm64.tar.gz"
      sha256 "99d9f7d4a3bbb20670a9dd6eada65644a79dae9f1660446e3d637b59b876cec5"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.3.3/noop-v1.3.3-darwin-x64.tar.gz"
      sha256 "f007b008c80bb28ad7383f7ca87035c4174835cfd2b6cc0e3d3753aaab339ec5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.3.3/noop-v1.3.3-linux-arm64.tar.gz"
      sha256 "e9edbfc396f001778b42b624a97fb6eaddab7efd4c7786c6e1de5421a2e73b9e"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.3.3/noop-v1.3.3-linux-x64.tar.gz"
      sha256 "37db9ed281fffb56368f852ecc96e1955c0a2dab8140aa6e99d19325d857c39a"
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
