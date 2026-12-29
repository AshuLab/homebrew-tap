class Carrier < Formula
  desc "Run Claude Code, Codex and Antigravity on your own machines, live or unattended"
  homepage "https://github.com/AshuLab/carrier"
  license "MIT"

  depends_on "gh"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.46.0/carrier-server-0.46.0-darwin-arm64.tar.gz"
      sha256 "b0f020a738e9558503ee285daba0ebc57bd83f9e8e15d8a726e08d7070103be1"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.46.0/carrier-server-0.46.0-darwin-x64.tar.gz"
      sha256 "67cd9e765a1f057c7f83470207bcbab8660ca5df64818c9ed24444e3b5c39c89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.46.0/carrier-server-0.46.0-linux-arm64.tar.gz"
      sha256 "80ce0cde4a9e5168fc325a64fd199c691701a4b99985fe1c3288235896660193"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.46.0/carrier-server-0.46.0-linux-x64.tar.gz"
      sha256 "fb3b8c81d42ba0e9e68173ed4115b465bc339e939279c350825c15babe8f413c"
    end
  end

  def install
    # the executable loads its addons and their libraries from beside its real path, so all stay together in libexec
    libexec.install Dir["bin/*"]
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
