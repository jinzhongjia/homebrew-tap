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
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.5/noop-v1.4.5-darwin-arm64.tar.gz"
      sha256 "97fa77bbf40f9d840cee5bec3151a81b94bb471c964a5317f9d42a560efff227"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.5/noop-v1.4.5-darwin-x64.tar.gz"
      sha256 "d6e509e7514c77e72440a8b60ef190dbe1997c549016639688988a886d8a38df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.5/noop-v1.4.5-linux-arm64.tar.gz"
      sha256 "31b704a915e2391b51fdf4ba7814ba2c6fd4286e94284f8fb0e5026950f6d356"
    end
    on_intel do
      url "https://github.com/jinzhongjia/noop/releases/download/v1.4.5/noop-v1.4.5-linux-x64.tar.gz"
      sha256 "8ee5ff43dd1054f606665b55f7da8037548975b34007a5e36b12db490106c6a8"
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
