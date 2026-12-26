cask "rar" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "7.30"
    sha256 "c13cb0b0c28c20c2665183641cb98e603208f4ed0bce25eadaffa757ef4c2a49"

    livecheck do
      url "https://www.rarlab.com/download.htm"
      regex(/>\s*RAR\s+for\s+macOS.*?v?(\d+(:?\.\d+)+)\s*</i)
    end
  end
  on_intel do
    version "7.23"
    sha256 "68b393c000758d477fde43c955ff7542f12f76f3f5e87cdda923152fc791bd4d"

    livecheck do
      skip "Legacy version"
    end
  end

  url "https://www.rarlab.com/rar/rarmacos-#{arch}-#{version.no_dots}.tar.gz"
  name "RAR Archiver"
  desc "Archive manager for data compression and backups"
  homepage "https://www.rarlab.com/"

  depends_on :macos

  binary "rar/rar"
  binary "rar/unrar"
  artifact "rar/default.sfx", target: "#{HOMEBREW_PREFIX}/lib/default.sfx"
  artifact "rar/rarfiles.lst", target: "#{HOMEBREW_PREFIX}/etc/rarfiles.lst"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  zap :not_required
end
