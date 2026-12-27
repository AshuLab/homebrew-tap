class Carrier < Formula
  desc "Run Claude Code, Codex and Antigravity on your own machines, live or unattended"
  homepage "https://github.com/AshuLab/carrier"
  license "MIT"

  depends_on "gh"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.44.0/carrier-server-0.44.0-darwin-arm64.tar.gz"
      sha256 "d59bdc5c5f5b64e91550b9bb04700f826d3660257b4291aa46da0e8052bd9f11"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.44.0/carrier-server-0.44.0-darwin-x64.tar.gz"
      sha256 "163bf3d47572823eaaa15dc89a572c8a64932b083e7cde82e080507e02061c35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.44.0/carrier-server-0.44.0-linux-arm64.tar.gz"
      sha256 "550582c221069171456d51bdce192e512c6fa7b174404badc2ed42acd7e4899a"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.44.0/carrier-server-0.44.0-linux-x64.tar.gz"
      sha256 "9c77cd3020f4b716c1bdf24bc56bae2f17f5b8c43c3e2d7f831c91aa3cde3170"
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
