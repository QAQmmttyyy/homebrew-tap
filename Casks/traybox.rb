cask "traybox" do
  version "0.2.0"
  sha256 "bca9f94104aba7170f72520b78826ea6faf9a635b6250523771ab41fd0005b72"

  url "https://github.com/QAQmmttyyy/TrayBox/releases/download/v#{version}/TrayBox-v#{version}-universal.dmg"
  name "TrayBox"
  desc "Lightweight native macOS menu bar tray overflow manager without Screen Recording"
  homepage "https://github.com/QAQmmttyyy/TrayBox"

  depends_on macos: ">= :sonoma"

  app "TrayBox.app"

  zap trash: [
    "~/Library/LaunchAgents/com.local.traybox.plist",
    "~/Library/Preferences/com.local.traybox.plist",
  ]
end
