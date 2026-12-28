class Carrier < Formula
  desc "Run Claude Code, Codex and Antigravity on your own machines, live or unattended"
  homepage "https://github.com/AshuLab/carrier"
  license "MIT"

  depends_on "gh"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.45.0/carrier-server-0.45.0-darwin-arm64.tar.gz"
      sha256 "25d85ddd099dae61ca5ca7cc118ab912dcbfae589ac25ff3f9a6f0a2efb210b6"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.45.0/carrier-server-0.45.0-darwin-x64.tar.gz"
      sha256 "986e57c0b20c0564d4100506a8496ac93189cc4b20e58fcac3a76c83ba50e2ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.45.0/carrier-server-0.45.0-linux-arm64.tar.gz"
      sha256 "f7e81ebbc749c652967e4536a774770c3770b50533d41af4838da11502ff2ea4"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.45.0/carrier-server-0.45.0-linux-x64.tar.gz"
      sha256 "81b82cede14fa6050ca1ce146f272f18f5f023ea2c496515e26bfc058028c3dc"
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
