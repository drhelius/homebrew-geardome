cask "gearlynx" do
  arch arm: "arm64", intel: "intel"

  version "1.2.42"
  sha256 arm:   "443b019028b429f99d9f551b9d27209f814dc7ff02afc315a4f59a071fdb86a3",
         intel: "c0c7d48af4a313c899c48cdc1ba8853ea0ce279828fd04b950d6db9740108cf5"

  url "https://github.com/drhelius/Gearlynx/releases/download/#{version}/Gearlynx-#{version}-desktop-macos-#{arch}.zip"
  name "Gearlynx"
  desc "Atari Lynx emulator"
  homepage "https://github.com/drhelius/Gearlynx"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  container nested: "Gearlynx.app.zip"

  app "Gearlynx.app"

  zap trash: [
    "~/Library/Preferences/com.drhelius.gearlynx.plist",
    "~/Library/Application Support/gearlynx",
  ]
end
