cask "a1edit" do
  arch arm: "arm64", intel: "x86_64"

  version "0.0.8-beta"
  sha256 arm:   "73b5f722b51af1e4c6d5c7e94ee78b77dc11524ef0bff29522770349a3696715",
         intel: "50810079826cf9619bc4cd48f1466fc4ed26845ae8a5e1e4698484183b34a7f9"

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
