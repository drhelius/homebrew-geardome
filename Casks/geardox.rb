cask "geardox" do
  arch arm: "arm64", intel: "intel"

  version "0.0.7"
  sha256 arm:   "637821639750226f0e0869eb95bb541228cbc4798a0da205d631d3c6586f7fd4",
         intel: "49c61432378e821ee908288b1bc1b50700cca88e3223f6f5b2aa3c0c15f81bf2"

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
