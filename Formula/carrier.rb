class Carrier < Formula
  desc "Autonomous epic orchestrator: ships and reviews Solve epics with AI agents"
  homepage "https://github.com/AshuLab/carrier"
  license "MIT"

  depends_on "gh"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.42.0/carrier-server-0.42.0-darwin-arm64.tar.gz"
      sha256 "724b7ffc6f425259b42b4d473e8d47bd028a766f27a17a36fb25b361e1d68d17"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.42.0/carrier-server-0.42.0-darwin-x64.tar.gz"
      sha256 "591c9cca785220f1eef7edc3cfb6640b0e99151699e05f49a7c683f28acf1f4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.42.0/carrier-server-0.42.0-linux-arm64.tar.gz"
      sha256 "ab118471865fd4d5d51e748fdf00e4645e5da86c2cf2bd698afb72a2a471cb2a"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.42.0/carrier-server-0.42.0-linux-x64.tar.gz"
      sha256 "1ecef015a189b0fa4bef3290cce78df19abf735fe1ec25f7deea052f3cc6b265"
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
