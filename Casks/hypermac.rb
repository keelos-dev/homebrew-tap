cask "hypermac" do
  version "1.6.4,hypermac-1.6-1eddfca-20261208T051805Z-macos-arm64"
  sha256 "cf003cee330c3427ee316094c3c481de8f0e62c688bc95b7fd1c9eb21e7d8336"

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
