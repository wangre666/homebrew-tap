cask "tiez-clipboard" do
  version "1.0.0"

  on_intel do
    url "https://github.com/jimuzhe/tiez-clipboard/releases/download/mac-v#{version}/TieZ_#{version}_x64.dmg"
    sha256 "6643f8b091116ea34bacfbc9b55073b571bd8f2a4848f6798ca0a34d833c375a"
  end

  on_arm do
    url "https://github.com/jimuzhe/tiez-clipboard/releases/download/mac-v#{version}/TieZ_#{version}_aarch64.dmg"
    sha256 "569a19d55c22fd887f4e8e7103fea29149b87b6b8e2b325c0158cdab54eadb1d"
  end

  name "TieZ"
  desc "Cross-platform clipboard manager with history, tags, sync and privacy protection"
  homepage "https://github.com/jimuzhe/tiez-clipboard"

  app "TieZ.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/TieZ.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.tiez",
    "~/Library/Application Support/TieZ",
    "~/Library/Logs/com.tiez",
    "~/Library/Preferences/com.tiez.plist",
    "~/Library/Saved Application State/com.tiez.savedState",
  ]
end
