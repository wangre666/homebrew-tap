cask "shandianshuo" do
  version "0.8.3"

  on_arm do
    url "https://github.com/shandianshuo/shandianshuo-releases/releases/download/v#{version}/shandianshuo_#{version}_arm64.dmg"
    sha256 "f3b9feda1ef004e250dc39f182ab67f9f44ea55d796a48a06a8351f9c5d780f0"
  end

  on_intel do
    url "https://github.com/shandianshuo/shandianshuo-releases/releases/download/v#{version}/shandianshuo_#{version}_x64.dmg"
    sha256 "2a8f94ef6d48629ad4047681fa82825c21c879ba0a48570e4ece41a6344cbca2"
  end

  name "闪电说"
  desc "AI voice assistant for fast input, replies and editing via voice commands"
  homepage "https://shandianshuo.cn/"

  app "闪电说.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/闪电说.app"]
  end

  zap trash: [
    "~/Library/Application Support/shandianshuo",
    "~/Library/Application Support/闪电说",
    "~/Library/Preferences/com.shandianshuo.plist",
    "~/Library/Logs/shandianshuo",
  ]
end
