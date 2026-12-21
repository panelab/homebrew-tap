cask "a1edit" do
  arch arm: "arm64", intel: "x86_64"

  version "0.0.6-beta"
  sha256 arm:   "0ee4e27a6430edac4ec6dfc5bbd5eda040d4d4bea98ee375899e0bc2587cfbac",
         intel: "a7dbb1e02661e5f3bfac6205e340d53a5222715f30a8e19d0a1b856d330f63d1"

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
