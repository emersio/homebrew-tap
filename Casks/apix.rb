cask "apix" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/emersio/apix/releases/download/v#{version}/Apix_#{version}_macos.zip"
  name "Apix"
  desc "Image editor with layers, filters and on-device AI"
  homepage "https://apixeditor.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Apix.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Apix.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.apixeditor",
    "~/Library/Caches/com.apixeditor",
    "~/Library/Preferences/com.apixeditor.plist",
    "~/Library/Saved Application State/com.apixeditor.savedState",
    "~/Library/WebKit/com.apixeditor",
  ]
end
