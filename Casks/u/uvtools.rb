cask "uvtools" do
  arch arm: "arm64", intel: "x64"
  os macos: "osx", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "7.2.3"
  sha256 arm:          "45d6e4ad5e98bbb4f6daf4a86babf3b11b3dc9babead3ceb3f384dbd5e40432e",
         intel:        "f84969cb8cb5fb3ecf0e1ed18cbd777be3f3a9ce5fb2e3b47a11c94aada1b48d",
         arm64_linux:  "a425c214c473ad5fc35393eaa86c11ba411e833f81660187bc4ec6eb30dc912c",
         x86_64_linux: "614ae4a2290442ef8b17750ccfea04b7bb5e83054f7fb1af2135b5d26142595b"

  on_macos do
    depends_on macos: :ventura

    app "UVtools.app"

    postflight_steps do
      run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
    end

    zap trash: [
      "~/Library/Application Support/UVtools",
      "~/Library/Preferences/com.UVtools.plist",
      "~/Library/Saved Application State/com.UVtools.savedState",
    ]
  end
  on_linux do
    app_image "UVtools_linux-#{arch}_v#{version}.AppImage",
              target: "UVtools.AppImage"

    zap trash: [
      "~/.cache/UVtools",
      "~/.config/UVtools",
      "~/.local/share/UVtools",
    ]
  end

  url "https://github.com/sn4k3/UVtools/releases/download/v#{version}/UVtools_#{os}-#{arch}_v#{version}.#{url_end}"
  name "UVtools"
  desc "MSLA/DLP, file analysis, calibration, repair, conversion and manipulation"
  homepage "https://github.com/sn4k3/UVtools"

  auto_updates true
end
