cask "clipboarditem" do
  version "0.2.0"
  sha256 "e0b42964fddb03ec298b454cdcf39fe2cb8fc169de451ccdd7c5248aea23aaa0"

  url "https://github.com/Arshgill01/ClipboardItem/releases/download/v#{version}/ClipboardItem-#{version}.zip"
  name "ClipboardItem"
  desc "Private, keyboard-first clipboard history for macOS"
  homepage "https://github.com/Arshgill01/ClipboardItem"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "ClipboardItem.app"

  zap trash: [
    "~/Library/Application Support/ClipboardItem",
    "~/Library/Preferences/com.clipboarditem.ClipboardItem.plist",
  ]

  caveats do
    unsigned_accessibility
  end
end
