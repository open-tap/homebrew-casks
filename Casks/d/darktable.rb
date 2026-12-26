cask "darktable" do
  arch arm: on_system_conditional(macos: "arm64", linux: "aarch64"), intel: "x86_64"
  os macos: "dmg", linux: "AppImage"
  url_name = on_system_conditional macos: "darktable", linux: "Darktable"

  on_macos do
    on_arm do
      version "5.8.0"
      sha256 "2f00950dfbd24a56048d642c4b1fa1c7a97c0209d28d9483f2a4c40332dd1cf6"

      livecheck do
        url :url
        regex(/^release[._-]v?(\d+(?:\.\d+)+)$/i)
        strategy :github_latest
      end

      depends_on macos: :sequoia
    end
    on_intel do
      version "5.6.1"
      sha256 "ab09e11d548a7028f7bacc2bc4549a272c4e8d385be0e38ecc9e7943914abe61"

      livecheck do
        skip "Legacy version"
      end

      # https://www.darktable.org/about/faq/#faq-mac-intel
      deprecate! date: "2026-11-29", because: :discontinued

      depends_on macos: :sequoia
    end

    app "darktable.app"

    postflight_steps do
      run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
    end

    uninstall quit: "org.darktable"
  end
  on_linux do
    version "5.8.0"
    sha256 arm64_linux:  "ae0b62258c2d8f7046d0078ed5d6bf70d20a0872ef274f5397b43effa293164f",
           x86_64_linux: "62dd003880061ca3840ec5087bfbf0a3873afffde55fedbd992a3a91d9607346"

    livecheck do
      url :url
      regex(/^release[._-]v?(\d+(?:\.\d+)+)$/i)
      strategy :github_latest
    end

    app_image "Darktable-#{version}-#{arch}.AppImage", target: "darktable.AppImage"
  end

  url "https://github.com/darktable-org/darktable/releases/download/release-#{version.major_minor_patch}/#{url_name}-#{version}-#{arch}.#{os}"
  name "darktable"
  desc "Photography workflow application and raw developer"
  homepage "https://www.darktable.org/"

  zap trash: [
    "~/.cache/darktable",
    "~/.config/darktable",
    "~/.local/share/darktable",
    "~/Library/Saved Application State/org.darktable.savedState",
  ]
end
