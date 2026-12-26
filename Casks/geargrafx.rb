cask "geargrafx" do
  arch arm: "arm64", intel: "intel"

  version "1.9.0"
  sha256 arm:   "82d1bcfcb1d393483ddc1ab74a40562f8c993ba6c9f32ba1f2f51512f0753075",
         intel: "10835c3edc8b787e18ff491675e2d043de0b1a33287f765d900b7ae13d0a12fb"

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
