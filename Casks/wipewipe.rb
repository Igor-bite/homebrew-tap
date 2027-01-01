cask "wipewipe" do
  version "0.1.0"
  sha256 "660a041e7de7e3b28519d85ad4e1ded8bc5b8ff49e52b447fbbd2e7b57c2a7eb"

  url "https://github.com/Igor-bite/WipeWipe/releases/download/v#{version}/WipeWipe-#{version}.zip"
  name "WipeWipe"
  desc "Free up iPhone space over USB and export photos without duplicates"
  homepage "https://github.com/Igor-bite/WipeWipe"

  livecheck do
    url :url
    strategy :github_latest
  end

  # WipeWipe updates itself: plain `brew upgrade` leaves it alone.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "WipeWipe.app"

  uninstall quit: "com.klyuzhevigor.wipewipe"

  zap trash: [
    "~/Library/Application Support/WipeWipe",
    "~/Library/Caches/com.klyuzhevigor.wipewipe",
    "~/Library/Caches/WipeWipe",
    "~/Library/Preferences/com.klyuzhevigor.wipewipe.plist",
  ]
end
