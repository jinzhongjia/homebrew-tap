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
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.15/noop-v1.4.15-darwin-arm64.tar.gz"
      sha256 "f35286b96562033496f098d952601f4bcd3d8e6dfe028c816b168477f979d0b5"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.15/noop-v1.4.15-darwin-x64.tar.gz"
      sha256 "070146b572c94626ab260759af0e1db80fc6297d7feef4d5874b1c2f0df16500"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.15/noop-v1.4.15-linux-arm64.tar.gz"
      sha256 "52fa396148a0cb53a8ecaa41cd081443b47194ec0223145dd05ee396bb2287c3"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.15/noop-v1.4.15-linux-x64.tar.gz"
      sha256 "4f7719972163bddf7929b9060fc64b09f3a103fe3d2eadb200370531f4e1b22b"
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
