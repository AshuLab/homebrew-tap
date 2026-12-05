cask "carrier" do
  version "0.27.0"

  on_arm do
    sha256 "861e3d2a816574c253feb190fb396459199a7aacd0fd7068df3e64d8acf9c7ee"
    url "https://github.com/AshuLab/carrier/releases/download/v#{version}/Carrier-#{version}.zip"
  end
  on_intel do
    sha256 "96f6e3957e14d787189bf2f4ec90c11e0d0b38a8422e9a3887de61fbe2996098"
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
