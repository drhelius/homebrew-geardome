cask "geartowns" do
  arch arm: "arm64", intel: "intel"

  version "1.0.14"
  sha256 arm:   "940792f21c98868900ed6d1ea7d6187989b48462cd0a9586ad74847d772427ed",
         intel: "86dbb1f54519c7440f725352f1a2b4a4bdc5125091629699c1fb84c5f177a5f4"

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
