cask "envarso" do
  version "2.3.2"
  sha256 "488924dd48903dc21b3fd865f5fb319975b75ce87f45ee6b0d471e33ddc7d692"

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
