cask "spacestation" do
  version "1.0.5"
  sha256 "7c4656214953ae8fb2913ba3c1f7c1bf053a5e6def47c303233cd6db2eaeb12a"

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
