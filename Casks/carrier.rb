cask "carrier" do
  version "0.27.1"

  on_arm do
    sha256 "583cfd5a9d63dba54673397baa788642f84cc2f12c86e108569cdfecc71a41d8"
    url "https://github.com/AshuLab/carrier/releases/download/v#{version}/Carrier-#{version}.zip"
  end
  on_intel do
    sha256 "c03d3d0624013cee8e34c0271b3ea6a68c3fb23638699b05d7fd819148b01ef5"
    url "https://github.com/AshuLab/carrier/releases/download/v#{version}/Carrier-#{version}-intel.zip"
  end

  name "Carrier"
  desc "Mac app for Carrier, the autonomous epic orchestrator"
  homepage "https://github.com/AshuLab/carrier"

  auto_updates true
  depends_on formula: "carrier"
  depends_on macos: :tahoe

  app "Carrier.app"

  # The app is signed ad hoc, not notarized (ADR 0017), and Homebrew quarantines what it downloads, so
  # Gatekeeper would stop it. Homebrew's own repository would not accept this step; this tap does.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Carrier.app"]
  end

  zap trash: [
    "~/Library/Caches/dev.ashulab.carrier",
    "~/Library/Preferences/dev.ashulab.carrier.plist",
  ]
end
