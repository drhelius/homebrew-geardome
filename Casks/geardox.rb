cask "geardox" do
  version "1.1.1"
  sha256 "6806b5900460eb1a524c4a50d6527ac854d5c205ef835355e4f53e4c6ea671d2"

  url "https://github.com/drhelius/Geardox/releases/download/#{version}/Geardox-#{version}-desktop-macos-arm64.zip"
  name "Geardox"
  desc "MS-DOS PC/AT emulator"
  homepage "https://github.com/drhelius/Geardox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  container nested: "Geardox.app.zip"

  app "Geardox.app"

  zap trash: [
    "~/Library/Preferences/com.drhelius.Geardox.plist",
    "~/Library/Application Support/geardox",
  ]
end
