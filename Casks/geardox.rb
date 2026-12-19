cask "geardox" do
  arch arm: "arm64", intel: "intel"

  version "0.0.9"
  sha256 arm:   "447fdef970dffe230171a7c1de1268d5ac3add28f08fdc6b7ec509f6f00923a4",
         intel: "19ea7f4447c59a04c78ccfc1b4ba562322eb737e818aeab466f21d41af513f4b"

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
