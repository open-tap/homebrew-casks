cask "asix-ax88179" do
  version "2.6.0,1951"
  sha256 "d4a7bb5d7fc827a70a96ecfba9fabf58e3f6c8130bdbc1dfc0c01dd36eb89815"

  url "https://www.asix.com.tw/en/support/download/file/#{version.csv.second}"
  name "AX88179"
  desc "USB 3.0 to gigabit ethernet drivers for ASIX Electronics devices"
  homepage "https://www.asix.com.tw/en/support/download"

  livecheck do
    url "https://www.asix.com.tw/en/support/download/step2/11/2/3"
    regex(%r{data-href=.*?/download/file/(\d+).*?macOS\s*12.*?(?:<br>)?\s*?(\d+(?:\.\d+)+)<}mi)
    strategy :page_match do |page, regex|
      page.split(/class=['"]?list__item['"]?/).map do |list_item|
        list_item.scan(regex).map { |match| "#{match[1]},#{match[0]}" }
      end.flatten
    end
  end

  depends_on macos: :monterey
  container nested: "ASIX_USB_Device_Installer_macOS_12_above_Driver_v#{version.csv.first}/ASIX_USB_Device_Installer_v#{version.csv.first}.dmg"

  rename "ASIX_USB_Device_Un*.pkg", "AX88179_178A_Uninstall.pkg"

  pkg "ASIX_USB_Device_Installer_v#{version.csv.first}.pkg"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}"]
  end

  uninstall early_script: {
              executable:   "/usr/sbin/installer",
              args:         ["-pkg", "#{staged_path}/AX88179_178A_Uninstall.pkg", "-target", "/"],
              sudo:         true,
              must_succeed: false,
            },
            pkgutil:      [
              "com.asix.ax88179.uninstall",
              "com.asix.pkg.ASIXUSBDeviceAppInstaller*",
              "com.mygreatcompany.pkg.ASIXUSBDeviceAPPUninstall",
              "com.mygreatcompany.pkg.AX88179178A",
              "com.mygreatcompany.pkg.AX88179A772DDEXTAPPUninistaller",
            ]

  zap :not_required

  caveats do
    reboot
  end
end
