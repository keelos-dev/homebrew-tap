cask "hypermac" do
  version "1.6.8,hypermac-1.6-9e3c985-20261216T051522Z-macos-arm64"
  sha256 "d83cd83f029002867a0628d19b92ef13002cd0726f6de4663f0e64175f219abd"

  url "https://github.com/keelos-dev/hyperMAC/releases/download/#{version.csv.second}/#{version.csv.second}.dmg"
  name "hyperMAC"
  desc "Remote desktop (RDP) server and virtual machine manager"
  homepage "https://github.com/keelos-dev/hyperMAC"

  # The app updates itself ("Check for Updates…"); brew upgrade leaves it alone.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "hyperMAC.app"

  uninstall launchctl: [
              "dev.keelos.hypermac",
              "dev.keelos.hypermac.menu",
            ],
            quit:      "dev.keelos.hypermac",
            delete:    [
              "~/Library/LaunchAgents/dev.keelos.hypermac.menu.plist",
              "~/Library/LaunchAgents/dev.keelos.hypermac.plist",
            ]

  zap trash: "~/Library/Application Support/hyperMAC"
end
