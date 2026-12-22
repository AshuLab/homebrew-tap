class Carrier < Formula
  desc "Autonomous epic orchestrator: ships and reviews Solve epics with AI agents"
  homepage "https://github.com/AshuLab/carrier"
  license "MIT"

  depends_on "gh"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.39.0/carrier-server-0.39.0-darwin-arm64.tar.gz"
      sha256 "4399f827aafc707fcb0fc4260d5ed9d8531789b14660f37408ac90ca3f78d391"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.39.0/carrier-server-0.39.0-darwin-x64.tar.gz"
      sha256 "eec925bb23dc52b9f94d4f3b5362c563b7fade587617e8bb57e2e7f6f886b186"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.39.0/carrier-server-0.39.0-linux-arm64.tar.gz"
      sha256 "6ef5f607d2853b66bf23b35143a0ba0fbe2370c9a2b44d7eb2415cc9388c8103"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.39.0/carrier-server-0.39.0-linux-x64.tar.gz"
      sha256 "dcd529ff0a5ea807fff3849df312d7173da6f89707f972d7fc50f95a610e7a03"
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
