cask "egress" do
  version "0.1.0"
  sha256 "1d567799cb0c5cb5d7a337ffae5340f394462587e40460ac0864b96e105dcbaa"

  url "https://github.com/panelab/egress/releases/download/v#{version}/Egress-#{version}-arm64.dmg"
  name "Egress"
  desc "Network visualizer: VPNs, DNS, leaks, per-app traffic and where it goes"
  homepage "https://github.com/panelab/egress"

  livecheck do
    url "https://github.com/panelab/egress/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  # Egress updates itself (Egress > Check for Updates…).
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Egress.app"

  # Egress isn't notarized yet, so Gatekeeper would refuse the first start.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Egress.app"], must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Egress",
    "~/Library/Caches/com.panelab.egress",
    "~/Library/HTTPStorages/com.panelab.egress",
    "~/Library/Preferences/com.egress.Egress.plist",
    "~/Library/Preferences/com.panelab.egress.plist",
    "~/Library/Saved Application State/com.panelab.egress.savedState",
  ]
end
