cask "subzero" do
  version "0.5.0"
  sha256 "bc5d66965acdf1be47417b9a505b5c1d4d5a741cb7b285fc2b166e3ed55ecc66"

  url "https://github.com/Igor-bite/subzero/releases/download/v#{version}/Subzero-#{version}.zip"
  name "Subzero"
  desc "Menu bar kill switch that freezes apps when your IP leaves allowed countries"
  homepage "https://github.com/Igor-bite/subzero"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Subzero.app"

  uninstall quit: "com.klyuzhevigor.subzero"

  zap trash: [
    "~/Library/Application Support/Subzero",
    "~/Library/Containers/com.klyuzhevigor.subzero.safari",
    "~/Library/Preferences/com.klyuzhevigor.subzero.plist",
  ]
end
