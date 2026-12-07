cask "geardox" do
  arch arm: "arm64", intel: "intel"

  version "0.0.6"
  sha256 arm:   "972ad1fa6a32b2a30bc826755dbd1852f1d2a5052a29e01ded1d4a96d01d3d22",
         intel: "2e518e4e7a2a5b4c8ba34b23b69a0885e143b690b9a54ad0c02fcac75ccb2ea4"

  url "https://github.com/drhelius/Geardox/releases/download/#{version}/Geardox-#{version}-desktop-macos-#{arch}.zip"
  name "Geardox"
  desc "MS-DOS PC/AT emulator"
  homepage "https://github.com/drhelius/Geardox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  container nested: "Geardox.app.zip"

  app "Geardox.app"

  zap trash: [
    "~/Library/Preferences/com.drhelius.Geardox.plist",
    "~/Library/Application Support/geardox",
  ]
end
