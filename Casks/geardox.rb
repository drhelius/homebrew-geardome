cask "geardox" do
  arch arm: "arm64", intel: "intel"

  version "0.0.5"
  sha256 arm:   "2e9596c26801f9d5899f22938dbc69d6ecf81684455bac35c26e5ed82cbf7a83",
         intel: "60d247f2fd4328f1051f5c8873fa08448a46724565bfcc29cdca78893f83f1e9"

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
