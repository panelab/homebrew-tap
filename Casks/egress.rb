cask "egress" do
  version "0.1.1"
  sha256 "229792c48a0d80a9680d91025ff924f462f5e21e4daca07faa6eb82854bf0f76"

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
  depends_on macos: :sonoma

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
