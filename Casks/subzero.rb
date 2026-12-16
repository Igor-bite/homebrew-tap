cask "subzero" do
  version "0.10.0"
  sha256 "4113ef387efa6185d543509a8134601e73f86e3352d8a2366584ebee0f1093bb"

  url "https://github.com/Igor-bite/subzero/releases/download/v#{version}/Subzero-#{version}.zip"
  name "Subzero"
  desc "Menu bar kill switch that freezes apps when your IP leaves allowed countries"
  homepage "https://github.com/Igor-bite/subzero"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Subzero updates itself (since 0.6.0): plain `brew upgrade` leaves it alone.
  auto_updates true

  depends_on macos: :sequoia

  app "Subzero.app"

  uninstall quit: "com.klyuzhevigor.subzero"

  # Not in `uninstall`: Homebrew runs those directives on upgrade too, and the network filter
  # would need approving again after every `brew upgrade`. Plain uninstall leaves the extension
  # enabled, but with no Subzero it drops nothing and lets all traffic through (unless Subzero
  # was killed instead of quitting: then, until a restart, a stopping reaction may still drop
  # connections of protected apps).
  # `Subzero --deactivate-filter` removes the extension and the filter configuration and
  # exits; it may ask for an administrator password. Homebrew runs it after `quit` and before
  # the app is removed. Wrapped in sh: with the app already gone Homebrew would fail the whole
  # zap ("uninstall script does not exist"); a failed removal is not fatal either.
  zap script: {
        executable:   "/bin/sh",
        args:         [
          "-c",
          '[ -x "$0" ] && "$0" --deactivate-filter; exit 0',
          "#{appdir}/Subzero.app/Contents/MacOS/Subzero",
        ],
        must_succeed: false,
      },
      trash:  [
        "~/Library/Application Support/Subzero",
        "~/Library/Containers/com.klyuzhevigor.subzero.safari",
        "~/Library/Preferences/com.klyuzhevigor.subzero.plist",
      ]
end
