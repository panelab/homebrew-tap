cask "a1edit" do
  arch arm: "arm64", intel: "x86_64"

  version "0.0.4-beta"
  sha256 arm:   "56e9675c6c0c6a73ae8d36f501d841b236bcdb3b5bede0450f23c643a4f0e0e8",
         intel: "ee7e1b943cc143fa0dbad919867fa6caafe34e43da7eba8c1fb0958642cdde31"

  url "https://github.com/panelab/a1edit/releases/download/v#{version}/A1Edit-#{version}-#{arch}.dmg"
  name "A1Edit"
  desc "GPU-rendered video editor with a multitrack timeline"
  homepage "https://github.com/panelab/a1edit"

  livecheck do
    url :url
    strategy :github_latest
    regex(/^v?(\d+(?:\.\d+)+(?:-[\w.]+)?)$/i)
  end

  # A1Edit updates itself (Help > Check for Updates).
  auto_updates true
  depends_on macos: :ventura

  app "A1Edit.app"

  # A1Edit isn't notarized yet, so Gatekeeper would refuse the first start.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/A1Edit.app"], must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/a1edit",
    "~/Library/Caches/a1edit",
    "~/Library/Caches/io.github.a1edit",
    "~/Library/HTTPStorages/io.github.a1edit",
    "~/Library/Preferences/a1edit",
    "~/Library/Preferences/io.github.a1edit.plist",
    "~/Library/Saved Application State/io.github.a1edit.savedState",
  ]
end
