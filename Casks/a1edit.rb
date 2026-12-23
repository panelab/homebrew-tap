cask "a1edit" do
  arch arm: "arm64", intel: "x86_64"

  version "0.0.9-beta"
  sha256 arm:   "c08d2af6234248c14a66bb81320b29d47e2f3b8e83d46aaa29314b72ee4346c5",
         intel: "ec4c9db444ac98f65f9adb5e58dec12f2b77b67d145c067d783cd15d06ab3354"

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
