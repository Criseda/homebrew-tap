cask "taskman" do
  version "0.1.0"
  sha256 "120baf8d28b36097be89e5138a7b48640eb0f2890b7fc4150b563d10a3de29ee"

  url "https://github.com/Criseda/taskman-macos/releases/download/v#{version}/TaskMan-#{version}.zip"
  name "TaskMan"
  desc "System monitor that works like Windows Task Manager"
  homepage "https://github.com/Criseda/taskman-macos"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "TaskMan.app"

  zap trash: [
    "~/Library/Application Support/io.github.criseda.taskman",
    "~/Library/Caches/io.github.criseda.taskman",
    "~/Library/Preferences/io.github.criseda.taskman.plist",
    "~/Library/Saved Application State/io.github.criseda.taskman.savedState",
  ]

  caveats <<~EOS
    TaskMan is not notarized by Apple yet, so macOS blocks the first launch.
    To allow it, open TaskMan once, then choose Open Anyway in
    System Settings > Privacy & Security. Or run:
      xattr -dr com.apple.quarantine #{appdir}/TaskMan.app
  EOS
end
