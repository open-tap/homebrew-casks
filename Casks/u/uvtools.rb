cask "uvtools" do
  arch arm: "arm64", intel: "x64"
  os macos: "osx", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "7.2.1"
  sha256 arm:          "3fd08607ec43f117ba7c06a2d6af29af5e2d030f7a6bded8240554c8bf6d7318",
         intel:        "d986f3b93c226e798784865bfa0560b2839474747a6accc922ad9a6296cd2899",
         arm64_linux:  "49185e9c9b933877f40eb79a3ec6aecd0adec8d7b824460844e714519fb7ed2d",
         x86_64_linux: "4824a607676a869f740237129b10f89bcd7a31439dce3d76a477ee156655b370"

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
  end

  url "https://github.com/sn4k3/UVtools/releases/download/v#{version}/UVtools_#{os}-#{arch}_v#{version}.#{url_end}"
  name "UVtools"
  desc "MSLA/DLP, file analysis, calibration, repair, conversion and manipulation"
  homepage "https://github.com/sn4k3/UVtools"

  auto_updates true
end
