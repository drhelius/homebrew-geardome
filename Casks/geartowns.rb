cask "geartowns" do
  arch arm: "arm64", intel: "intel"

  version "1.0.13"
  sha256 arm:   "6ed0402dee1c36f0db2cf55c949a9c9e913164fce4229a478a641d5e76b5e3ff",
         intel: "fac1ffa4f4cd69c02f3c25e7430589c2d70927e76c235ba358b568cf92120af7"

  url "https://github.com/drhelius/Geartowns/releases/download/#{version}/Geartowns-#{version}-desktop-macos-#{arch}.zip"
  name "Geartowns"
  desc "FM Towns emulator"
  homepage "https://github.com/drhelius/Geartowns"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  container nested: "Geartowns.app.zip"

  app "Geartowns.app"

  zap trash: [
    "~/Library/Preferences/com.drhelius.Geartowns.plist",
    "~/Library/Application Support/geartowns",
  ]
end
