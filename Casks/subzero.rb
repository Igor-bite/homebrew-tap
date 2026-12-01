cask "subzero" do
  version "0.6.0"
  sha256 "059921b2c38e6e6c702becfb8bcf6a413350c5c6396195591e3b5ae0cbb5cf1f"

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
