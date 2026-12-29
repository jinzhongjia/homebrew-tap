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
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.9/noop-v1.4.9-darwin-arm64.tar.gz"
      sha256 "ef08f7a321d0eb5463a3a65455f2407ca890514e89a4d8796e3cc18decd9b44a"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.9/noop-v1.4.9-darwin-x64.tar.gz"
      sha256 "1273b6dbcd8558f83cce30ea18ecf172e723139c8ddcd6b7986684dba42ee0f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.9/noop-v1.4.9-linux-arm64.tar.gz"
      sha256 "ec6ea89ec363931d062a24d628cad4ae1c6e96d7a1a877530aa72c752574eb89"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.9/noop-v1.4.9-linux-x64.tar.gz"
      sha256 "8ef858a87d958beb71b4967c35703514206f31a3502a4dc934b8ad093f3f3843"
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
