cask "geardox" do
  arch arm: "arm64", intel: "intel"

  version "0.0.8"
  sha256 arm:   "a9640df919f1fedf49ef6a316e19c1c4b5d3e963663ede77257ef0540b6f42c6",
         intel: "fe9b7f7b1e6fa9210e77c828337f07fc03b9187faad98f3eb0d761d8fd269661"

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
