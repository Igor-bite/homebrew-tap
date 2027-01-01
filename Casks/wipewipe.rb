cask "wipewipe" do
  version "0.1.1"
  sha256 "0413a494d5137c84ac5843746a6f1dd2b34f172371c775fe86c7aff21b8a7ce2"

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
