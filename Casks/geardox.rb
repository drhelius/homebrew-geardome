cask "geardox" do
  arch arm: "arm64", intel: "intel"

  version "1.0.0"
  sha256 arm:   "ada097b7c30209c936dc9f80c433408adc190f72f1192e1c2fd90c0ca74a8a44",
         intel: "e5b3d4e681476492144d57a6abf37dd6e10ec452fda635e4cad6db5ea8ca8e4a"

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
