cask "carrier" do
  version "0.33.0"

  on_arm do
    sha256 "8f80dd0bf64c9373b5f59f9a999faf5006d7d173234c1aa4625f25e738de7526"
    url "https://github.com/AshuLab/carrier/releases/download/v#{version}/Carrier-#{version}.dmg"
  end
  on_intel do
    sha256 "03e01ba16852bafe6e9ed70f183aaab8fd0cb926707ccaf5766fb4ff0bad67d0"
    url "https://github.com/AshuLab/carrier/releases/download/v#{version}/Carrier-#{version}-intel.dmg"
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
