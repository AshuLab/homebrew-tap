cask "carrier" do
  version "0.28.0"

  on_arm do
    sha256 "17136351a87ec874d02f668eb8b524cda1442321d1079b4c95f716ad767db728"
    url "https://github.com/AshuLab/carrier/releases/download/v#{version}/Carrier-#{version}.zip"
  end
  on_intel do
    sha256 "48e0efe8f5a5a3415987b2d2da13fd1212565f06f8230629ab4b8f9f4d04615a"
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
