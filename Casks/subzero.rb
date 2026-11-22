cask "subzero" do
  version "0.4.2"
  sha256 "27d3748adeb94b35e41d222e86e3e53f705a49d30ae8568266a4fe73c1e65797"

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
