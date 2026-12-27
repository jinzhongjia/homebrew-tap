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
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.8/noop-v1.4.8-darwin-arm64.tar.gz"
      sha256 "265eb44f22a11fc745b323f5a42826f13fef2e1d96d4723bf70a0e57678ee9ef"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.8/noop-v1.4.8-darwin-x64.tar.gz"
      sha256 "27146adc4e24abe359d0c912e8d0dc040e08e2d56509a1b57b360ede3a1f52fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.8/noop-v1.4.8-linux-arm64.tar.gz"
      sha256 "6aeeb389427a28a23e4d56600e062e8cd6ea54b341970da3cbec011261c7a801"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.8/noop-v1.4.8-linux-x64.tar.gz"
      sha256 "a56db42b84a6db0a1d33f4eefd3451c2f29fd5b07790daa9e09510d1e43e1e8f"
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
