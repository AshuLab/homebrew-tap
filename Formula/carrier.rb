class Carrier < Formula
  desc "Autonomous epic orchestrator: ships and reviews Solve epics with AI agents"
  homepage "https://github.com/AshuLab/carrier"
  license "MIT"

  depends_on "gh"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.43.0/carrier-server-0.43.0-darwin-arm64.tar.gz"
      sha256 "760cf96b35818113ddf0f967092522e8fe8690f41fc03a16990c255aa70c317a"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.43.0/carrier-server-0.43.0-darwin-x64.tar.gz"
      sha256 "243e19ae6ba9cacfa68cf57885f22fb0fd99e178d11077051b2a6119a129f54c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.43.0/carrier-server-0.43.0-linux-arm64.tar.gz"
      sha256 "67c6d47a8a41ec1bc35a0034a60f7ed4ba2cd9370b47ff36dcfd617bc4dcda84"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.43.0/carrier-server-0.43.0-linux-x64.tar.gz"
      sha256 "15f37d75c07a117ec4e3defda4ebc31cd1dd3bbb87c1b84d8509b09884c8e9f8"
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
