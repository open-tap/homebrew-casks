cask "pass-simple" do
  version "1.4.2"
  sha256  "cb23fe5d2da51f15f978d2a92038e02cc84f91691101be8dee44c1e82b9d40fd"

  url "https://downloads.sourceforge.net/pass-simple/pass-simple-#{version}-Darwin.dmg"
  name "Pass simple"
  desc "GUI for pass cli util"
  homepage "https://sourceforge.net/projects/pass-simple/"

  livecheck do
    url :url
    regex(%r{url=.*?/pass-simple[._-]v?(\d+(?:\.\d+)+)(?:[._-]Darwin)?\.dmg}i)
  end

  depends_on formula: "botan"
  depends_on formula: "json-c"
  depends_on formula: "pass"
  depends_on formula: "pinentry-mac"
  depends_on macos: :golden_gate

  app "pass-simple.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/Library/Caches/Pass simple",
    "~/Library/Caches/pass-simple",
    "~/Library/Preferences/com.shemeshg.PassSimple.plist",
  ]
end
