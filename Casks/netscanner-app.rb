# NetScanner for macOS, the native app. The token has an -app suffix
# because the `netscanner` formula in this tap already takes the name.
cask "netscanner-app" do
  version "0.2.0"
  sha256 "b9b22750bf64728a7011ce0fa45f2423db74016bc9e13d4381ce6a07ee7a0688"

  url "https://github.com/Criseda/NetScanner-MacOS/releases/download/v#{version}/NetScanner-#{version}.zip"
  name "NetScanner"
  desc "Native app for the NetScanner LAN scanner"
  homepage "https://github.com/Criseda/NetScanner-MacOS"

  livecheck do
    url :url
    strategy :github_latest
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
