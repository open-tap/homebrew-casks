cask "ipepresenter" do
  arch arm: "arm", intel: "intel"

  version "7.3.2"
  sha256 arm:   "e2fa4360e9eccc4cad39889d8d79946411faed97c57d32967ba0e970f7cd777c",
         intel: "1e94132811d32bf134cb94ad7199ce4dd2f501b82a2631cf832c936d6124309e"

  url "https://github.com/otfried/ipe/releases/download/#{version}/ipepresenter-#{version}-mac-#{arch}.dmg"
  name "IpePresenter"
  desc "Make presentations from PDFs"
  homepage "https://ipepresenter.otfried.org/"

  livecheck do
    url :homepage
    regex(/href=.*?ipepresenter[._-](\d+(?:\.\d+)+)[._-]mac[._-]#{arch}\.dmg/i)
  end

  depends_on :macos

  app "IpePresenter.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/Library/Preferences/org.otfried.ipe.IpePresenter.plist",
    "~/Library/Saved Application State/org.otfried.ipe.IpePresenter.savedState",
  ]
end
