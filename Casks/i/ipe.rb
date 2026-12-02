cask "ipe" do
  arch arm: "arm", intel: "intel"

  version "7.3.1"
  sha256 arm:   "0f0ed3459812aaf3798de2efac35051381a989df076b584d35f95b977bb5243c",
         intel: "314f0c13dd55b8cff294773ace4e559c0f245ab9975919d07f388653d8175d68"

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
