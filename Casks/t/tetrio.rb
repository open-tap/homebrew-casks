cask "tetrio" do
  arch arm: "arm64", intel: "x86"

  sha256 arm:   "9aea8bd4650cdbb5dd3f3785a587ce8d7bee0fb5748b946c20c7316f79e6c26f",
         intel: "238323e9863b2b0a4b936b59d3611da94c67c525bfdef08ce09ed817308b12e3"

  on_arm do
    version "11"

    depends_on macos: :ventura
  end
  on_intel do
    version "10"

    depends_on :macos
  end

  url "https://tetr.io/about/desktop/builds/#{version}/TETR.IO%20Setup%20#{arch}.dmg"
  name "TETR.IO"
  desc "Free-to-play Tetris clone"
  homepage "https://tetr.io/about"

  livecheck do
    url "https://tetr.io/about/desktop/"
    regex(%r{href=.*builds/(\d+)/TETR\.IO[. _-]Setup[. _-]#{arch}\.dmg}i)
  end

  app "TETR.IO.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap trash: [
    "~/Library/Application Support/tetrio-desktop",
    "~/Library/Preferences/sh.osk.tetrio-client.plist",
    "~/Library/Saved Application State/sh.osk.tetrio-client.savedState",
    "~/Library/WebKit/sh.osk.tetrio-client",
  ]
end
