# NetScanner for macOS, the native app. The token has an -app suffix
# because the `netscanner` formula in this tap already takes the name.
cask "netscanner-app" do
  version "2.0.0"
  sha256 "c5c844fb7564dfc5297181882951b6ea0f02cc9e5a6cea7bde6345ca40be2eb1"

  url "https://github.com/Criseda/NetScanner/releases/download/macos-v#{version}/NetScanner-#{version}.zip"
  name "NetScanner"
  desc "Native app for the NetScanner LAN scanner"
  homepage "https://github.com/Criseda/NetScanner"

  # The engine and the Windows app release from the same repository, so
  # "latest" is not this app.
  livecheck do
    url :url
    regex(/^macos-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :tahoe

  app "NetScanner.app"

  zap trash: [
    "~/Library/Application Support/io.github.criseda.netscanner.app",
    "~/Library/Caches/io.github.criseda.netscanner.app",
    "~/Library/Preferences/io.github.criseda.netscanner.app.plist",
    "~/Library/Saved Application State/io.github.criseda.netscanner.app.savedState",
  ]

  caveats <<~EOS
    NetScanner is not notarized by Apple yet, so macOS blocks the first launch.
    To allow it, open NetScanner once, then choose Open Anyway in
    System Settings > Privacy & Security. Or run:
      xattr -dr com.apple.quarantine #{appdir}/NetScanner.app
  EOS
end
