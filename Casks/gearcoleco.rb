cask "gearcoleco" do
  arch arm: "arm64", intel: "intel"

  version "1.8.3"
  sha256 arm:   "49d917bfe84c15c6da52471b38b5432fc54dbe04740e80ce739a3485de81d692",
         intel: "5ae118e6c5a8525f76ea6be4eb0c558e3438a5ca4621dd00f51e10e0da00b8a2"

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
