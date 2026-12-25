cask "spacestation" do
  version "1.0.6"
  sha256 "f226a3a4c663a093271e3b6d25c98bb71d5988fcc52b33ce2751298f4df1debc"

  url "https://github.com/gregorycarter/SpaceStation/releases/download/v#{version}/SpaceStation-#{version}.dmg"
  name "SpaceStation"
  desc "Menu bar app for naming and managing Spaces"
  homepage "https://github.com/gregorycarter/SpaceStation"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "SpaceStation.app"

  uninstall quit: "com.gregorycarter.SpaceStation"

  zap trash: "~/Library/Preferences/com.gregorycarter.SpaceStation.plist"
end
