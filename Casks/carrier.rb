cask "carrier" do
  version "0.36.0"

  on_arm do
    sha256 "901d79d86a89687d4f7f8031d50bbb8b7a3c7b41a9a16d6bffb31ce7a9725acf"
    url "https://github.com/AshuLab/carrier/releases/download/v#{version}/Carrier-#{version}.dmg"
  end
  on_intel do
    sha256 "12d8db63b9a8acd9f29d8b0bba5d7ea4208a7450adb98fb3c9b3232af1d469e4"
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
