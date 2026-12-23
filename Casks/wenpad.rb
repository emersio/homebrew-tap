cask "wenpad" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/emersio/wenpad/releases/download/v#{version}/WenPad_#{version}_macos.zip"
  name "WenPad"
  desc "Writing app for Markdown, notes, code and config files"
  homepage "https://wenpad.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "WenPad.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/WenPad.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.wenpad",
    "~/Library/Caches/com.wenpad",
    "~/Library/Preferences/com.wenpad.plist",
    "~/Library/Saved Application State/com.wenpad.savedState",
    "~/Library/WebKit/com.wenpad",
  ]
end
