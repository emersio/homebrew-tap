cask "wenpad" do
  version "1.2.1"
  sha256 "8e209ae7771cc2df9ea7b426626a7f706ef72c6e1d00f82016c2f6936d3920e7"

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
