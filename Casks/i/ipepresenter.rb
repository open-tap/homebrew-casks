cask "ipepresenter" do
  arch arm: "arm", intel: "intel"

  version "7.3.1"
  sha256 arm:   "2c0bc0655e9d30a322ce29b25fb09ef7803f2a2018d90030b9a3498cb1fe0c0d",
         intel: "01606530b2875a2eda56addc0cd8a72f5b613378c5c4b1811127b3296835ad37"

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
