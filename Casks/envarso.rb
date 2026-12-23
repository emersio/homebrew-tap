cask "envarso" do
  version "2.3.0"
  sha256 "90fbe657e551508c5edfb1895eec913e777725c402395c94a8da514f00865423"

  url "https://github.com/emersio/envarso/releases/download/v#{version}/Envarso_#{version}_macos.zip"
  name "Envarso"
  desc "Local-first library for environment variables"
  homepage "https://envarso.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Envarso.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Envarso.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.envarso",
    "~/Library/Caches/com.envarso",
    "~/Library/Preferences/com.envarso.plist",
    "~/Library/Saved Application State/com.envarso.savedState",
    "~/Library/WebKit/com.envarso",
  ]
end
