cask "geardox" do
  arch arm: "arm64", intel: "intel"

  version "0.0.4"
  sha256 arm:   "6899494a13973d1acbf146b95e37b21a5e6d81422d7c7b0b13e2d3772391fca8",
         intel: "58745964175f6e072844d7763d4134b782d9a617a31ec8e6e5f2fc2e38da1905"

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
