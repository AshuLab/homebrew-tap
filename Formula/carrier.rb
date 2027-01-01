class Carrier < Formula
  desc "Run Claude Code, Codex and Antigravity on your own machines, live or unattended"
  homepage "https://github.com/AshuLab/carrier"
  license "MIT"

  depends_on "gh"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.47.0/carrier-server-0.47.0-darwin-arm64.tar.gz"
      sha256 "630ab9fecf448df27cfd18aad83b5fcd1bf8c1f711f23bf031a690fc14079b7b"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.47.0/carrier-server-0.47.0-darwin-x64.tar.gz"
      sha256 "28fe15df396d29b4273e998ef50eb4e23101ce5ec8e3aef0767dbc8d0e40e535"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AshuLab/carrier/releases/download/v0.47.0/carrier-server-0.47.0-linux-arm64.tar.gz"
      sha256 "4c4df73c160639946ad0b1e66f0f3b7de435c7c34232896022eaa349b3b35f71"
    end
    on_intel do
      url "https://github.com/AshuLab/carrier/releases/download/v0.47.0/carrier-server-0.47.0-linux-x64.tar.gz"
      sha256 "bdb1dca3110d9cdd8ccef0dab857ecba26d300ffa27f88fd41845d50778b418f"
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
