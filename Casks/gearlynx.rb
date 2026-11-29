cask "gearlynx" do
  arch arm: "arm64", intel: "intel"

  version "1.2.41"
  sha256 arm:   "f0e29af81a8e458c55284c9a1914a28ceb412588d49635555279c57eef78d3d8",
         intel: "e45aeca4a49db5c9d3e8bd4e53ac70c55ab4a6849ceda018388c31cf6bacd232"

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
