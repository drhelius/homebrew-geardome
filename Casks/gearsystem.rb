cask "gearsystem" do
  arch arm: "arm64", intel: "intel"

  version "3.9.28"
  sha256 arm:   "254a0429f2e40d932916bfb75bd5397b199123d9d9c2d85e2042ec153cf8c35b",
         intel: "9d89dee1cbd1ae11e6988b64363966227bfac448a311cc33aeb2e7a4e490ff07"

  url "https://github.com/drhelius/Gearsystem/releases/download/#{version}/Gearsystem-#{version}-desktop-macos-#{arch}.zip"
  name "Gearsystem"
  desc "Sega Master System / Game Gear / SG-1000 emulator"
  homepage "https://github.com/drhelius/Gearsystem"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  container nested: "Gearsystem.app.zip"

  app "Gearsystem.app"

  zap trash: [
    "~/Library/Preferences/com.drhelius.gearsystem.plist",
    "~/Library/Application Support/gearsystem",
  ]
end
