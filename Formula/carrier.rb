class Carrier < Formula
  desc "Autonomous epic orchestrator: ships and reviews Solve epics with AI agents"
  homepage "https://github.com/AshuLab/carrier"
  license "MIT"

  depends_on "gh"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.38.0/carrier-server-0.38.0-darwin-arm64.tar.gz"
      sha256 "434245040ed973b314c113d20fafd14efdfb89314e14fc9b37f8ee2d14dfeb46"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.38.0/carrier-server-0.38.0-darwin-x64.tar.gz"
      sha256 "3d9bda9588d32c1b7f9a86521d4b4e012f5f9857f58953dc3a51ef4a8ac58b9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.38.0/carrier-server-0.38.0-linux-arm64.tar.gz"
      sha256 "63210c6c8b46e6fc02dddaf6921a6fe35a2a7482ecefb3a5315a7ab44fbf7e5b"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.38.0/carrier-server-0.38.0-linux-x64.tar.gz"
      sha256 "cc9f16a60020c194ec2f420bd530ac174701913c4c1e78b001423557d44b5bce"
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
