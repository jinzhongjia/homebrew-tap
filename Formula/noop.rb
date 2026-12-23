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
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.1/noop-v1.4.1-darwin-arm64.tar.gz"
      sha256 "7dca7c179bac7673664847454ed8599dd35ff0aefc0fdebb765efc368486a82e"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.1/noop-v1.4.1-darwin-x64.tar.gz"
      sha256 "5df7135bc428bc26f8b61f46c84f10917ba52fc0581aca91ae9bf46b46a0b311"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.1/noop-v1.4.1-linux-arm64.tar.gz"
      sha256 "b2db53044019b2fb7a7b8800b3e4bf2e6f5e03a70d134f6061f70612f2299267"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.1/noop-v1.4.1-linux-x64.tar.gz"
      sha256 "5fb09ee26880068d473ac99d77d0337c4a49d12ef80a88824312ec21bf2833c2"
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
