class Carrier < Formula
  desc "Autonomous epic orchestrator: ships and reviews Solve epics with AI agents"
  homepage "https://github.com/AshuLab/carrier"
  license "MIT"

  depends_on "gh"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.41.0/carrier-server-0.41.0-darwin-arm64.tar.gz"
      sha256 "37b8132d5ec7c0edc58379699269fc1dd58c2c28c04f3782fe66fbbdc82bca9a"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.41.0/carrier-server-0.41.0-darwin-x64.tar.gz"
      sha256 "09497ad0e606fd23e6be14e66326a18a162c52d200330dd5a79ef829611132dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.41.0/carrier-server-0.41.0-linux-arm64.tar.gz"
      sha256 "e3f03f22c19737f7f614895a93c3c1dac903d4793f1cba3519162a04e7ec1f10"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.41.0/carrier-server-0.41.0-linux-x64.tar.gz"
      sha256 "f988a1e24f78b8f45bdb4c50d5022d894c6308595353448d9820867a2fab82db"
    end
  end

  def install
    # the executable loads sqlite.node from beside its real path, so both stay together in libexec
    libexec.install "bin/carrier", "bin/sqlite.node"
    bin.install_symlink libexec/"carrier"
  end

  def caveats
    <<~EOS
      If `carrier server install` ran your server at login with a version before 0.38.0,
      run `carrier server install` once: that job ran Node, which this formula no longer has.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/carrier --version")
  end
end
