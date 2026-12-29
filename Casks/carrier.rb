cask "carrier" do
  version "0.46.0"

  on_arm do
    sha256 "e63a7fc366e9f0bd8623753c05b488ae42f3d2311ef296054aa0fcc507bb6c38"
    url "https://github.com/AshuLab/carrier/releases/download/v#{version}/Carrier-#{version}.dmg"
  end
  on_intel do
    sha256 "f5769d8dcaa56a7e93b4a32bbdb6374453c1f973f4cfc23783fd4685024e5306"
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
