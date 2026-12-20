# frozen_string_literal: true

cask "ledge" do
  version "0.1.0"
  sha256 "f9a8ccd7152c461a2417214fec7a421efce8e73ba73dbd134d781bd2c32b2250"

  url "https://github.com/alanjose10/ledge/releases/download/v#{version}/Ledge-#{version}.zip"
  name "Ledge"
  desc "Touch dashboard for the Corsair Xeneon Edge"
  homepage "https://github.com/alanjose10/ledge"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Ledge.app"
  binary "#{appdir}/Ledge.app/Contents/MacOS/ledgectl"

  # The app has a self-signed signature and no notarization, so Gatekeeper blocks a quarantined copy.
  # Remove the flag in the staged copy, before the move to the Applications folder.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "Ledge.app"], chdir: "."
  end

  uninstall quit: "io.github.alanjose10.Ledge"

  zap trash: [
    "~/.config/ledge",
    "~/Library/Caches/io.github.alanjose10.Ledge",
    "~/Library/Preferences/io.github.alanjose10.Ledge.plist",
    "~/Library/WebKit/io.github.alanjose10.Ledge",
  ]
end
