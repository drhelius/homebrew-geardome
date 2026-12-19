cask "geargrafx" do
  arch arm: "arm64", intel: "intel"

  version "1.8.11"
  sha256 arm:   "0d1ac7d21d64308d57493c0386bf701978810440a547f8ea9c3199c68cdbfead",
         intel: "51fbff341bfc0ccded027acfbecb87972d8348e0f7810d59a8450a94f62f60b7"

  url "https://github.com/drhelius/Geargrafx/releases/download/#{version}/Geargrafx-#{version}-desktop-macos-#{arch}.zip"
  name "Geargrafx"
  desc "TurboGrafx-16 / PC Engine / SuperGrafx / PCE CD-ROM² emulator"
  homepage "https://github.com/drhelius/Geargrafx"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  container nested: "Geargrafx.app.zip"

  app "Geargrafx.app"

  zap trash: [
    "~/Library/Preferences/com.drhelius.geargrafx.plist",
    "~/Library/Application Support/geargrafx",
  ]
end
