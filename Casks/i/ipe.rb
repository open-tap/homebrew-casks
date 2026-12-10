cask "ipe" do
  arch arm: "arm", intel: "intel"

  version "7.3.2"
  sha256 arm:   "e3d884a6abfa0e8a4d9dd4e8e2355f0d2f9b35aec8d867c31a483b58b76fbcb6",
         intel: "f24ab7ba92761c2f7091c02446ec865d1e2cbd0becb0f2b823853b5c1bbd7f05"

  url "https://github.com/otfried/ipe/releases/download/#{version}/ipe-#{version}-mac-#{arch}.dmg"
  name "Ipe"
  desc "Drawing editor for creating figures in PDF format"
  homepage "https://ipe.otfried.org/"

  livecheck do
    url :homepage
    regex(/href=.*?ipe[._-](\d+(?:\.\d+)+)[._-]mac[._-]#{arch}\.dmg/i)
  end

  depends_on :macos

  app "Ipe.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/.ipe",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.otfried.ipe.ipe.sfl*",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.otfried.ipe.sfl*",
    "~/Library/Preferences/org.otfried.ipe.Ipe.plist",
    "~/Library/Saved Application State/org.otfried.ipe.savedState",
  ]
end
