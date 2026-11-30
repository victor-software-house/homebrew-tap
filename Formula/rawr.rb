class Rawr < Formula
  desc "Bring Claude Code agents back into their Rex panes after a restart"
  homepage "https://github.com/victor-software-house/rawr"
  version "0.0.10"
  license "MIT"

  # Each release builds for macOS on Apple silicon and for Linux on x64 only.
  # The arch dependency in each block refuses the other architecture before
  # any download, and its url names the same tarball so every variant loads.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/victor-software-house/rawr/releases/download/v#{version}/rawr_#{version}_macos_arm64.tar.gz"
      sha256 "573bed6c249e7182de794bad287714039b86e04ab4537873b3d12bd4d4869fc7"
    end
    on_intel do
      url "https://github.com/victor-software-house/rawr/releases/download/v#{version}/rawr_#{version}_macos_arm64.tar.gz"
      sha256 "573bed6c249e7182de794bad287714039b86e04ab4537873b3d12bd4d4869fc7"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/victor-software-house/rawr/releases/download/v#{version}/rawr_#{version}_linux_x64.tar.gz"
      sha256 "8fa7da5ffba73151136abfed71d8f92c78dae704b8b01ddf89593fecda2e1641"
    end
    on_arm do
      url "https://github.com/victor-software-house/rawr/releases/download/v#{version}/rawr_#{version}_linux_x64.tar.gz"
      sha256 "8fa7da5ffba73151136abfed71d8f92c78dae704b8b01ddf89593fecda2e1641"
    end
  end

  def install
    bin.install "rawr"
    generate_completions_from_executable(bin/"rawr", "completion")
  end

  # The first rawr window starts the daemon when none runs.
  # brew services starts it at login instead.
  service do
    run [opt_bin/"rawr", "daemon"]
    keep_alive true
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rawr --version")
  end
end
