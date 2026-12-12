cask "a1edit" do
  arch arm: "arm64", intel: "x86_64"

  version "0.0.1-beta"
  sha256 arm:   "949bbc13ee4a0c7985c29604f64809b209ecd2dbcb8be67d190fd8c0af793720",
         intel: "3d70a4282073c450426d5352436d039e6af99d456356be5c93fc4351eb6c7a22"

  url "https://github.com/panelab/a1edit/releases/download/v#{version}/A1Edit-#{version}-#{arch}.dmg"
  name "A1Edit"
  desc "GPU-rendered non-linear video editor with a multitrack timeline, color grading and an audio mixer"
  homepage "https://github.com/panelab/a1edit"

  livecheck do
    url :url
    strategy :github_latest
  end

  # A1Edit updates itself (Help > Check for Updates).
  auto_updates true
  depends_on macos: ">= :ventura"

  app "A1Edit.app"

  # A1Edit isn't notarized yet, so Gatekeeper would refuse the first start.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/A1Edit.app"]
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
