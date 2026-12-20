cask "carrier" do
  version "0.38.0"

  on_arm do
    sha256 "0af945fa9b2fe5a982a6715c4ba15fb8e57985d5ff9841ffc0d097f01d3d7e75"
    url "https://github.com/AshuLab/carrier/releases/download/v#{version}/Carrier-#{version}.dmg"
  end
  on_intel do
    sha256 "0ebcb87e8781eef6a12e1fcbeb8bb2df9e71cc03431a0fbead50f0f9443b8be3"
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
