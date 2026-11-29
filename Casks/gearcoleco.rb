cask "gearcoleco" do
  arch arm: "arm64", intel: "intel"

  version "1.8.2"
  sha256 arm:   "d1587bd477e45d2f805a440055063593b5021c8a4771b1f8150640455c5d4f39",
         intel: "8350e28efee6adcc29b86cb8d7e2f69d4fa7a9504f327c03bd23da84be52a13e"

  url "https://github.com/drhelius/Gearcoleco/releases/download/#{version}/Gearcoleco-#{version}-desktop-macos-#{arch}.zip"
  name "Gearcoleco"
  desc "ColecoVision emulator"
  homepage "https://github.com/drhelius/Gearcoleco"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  container nested: "Gearcoleco.app.zip"

  app "Gearcoleco.app"

  zap trash: [
    "~/Library/Preferences/com.drhelius.gearcoleco.plist",
    "~/Library/Application Support/gearcoleco",
  ]
end
