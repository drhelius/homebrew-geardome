cask "geartowns" do
  arch arm: "arm64", intel: "intel"

  version "1.0.15"
  sha256 arm:   "5ec6427a78a747ee9ecf26401bfac54c1f5f5a7313bec0d628f8c1e4b83fd5fa",
         intel: "431e22a911fc8e208d26169d9eeef69b0c781ac6fd6a5510161ea204fb971d88"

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
