cask "colab-playground" do
  version "0.8.0"
  sha256 "9ef6b3f05a88989cf1f3ba6325f3a56bb24af47db37bbe9b59cba7dd8460f144"

  url "https://github.com/scarletkc/colab-playground/releases/download/v#{version}/colab-playground-aarch64-apple-darwin.zip"
  name "Colab Playground"
  desc "Desktop client for managing Google Colab runtimes"
  homepage "https://github.com/scarletkc/colab-playground"

  depends_on :macos
  depends_on arch: :arm64

  app "colab-playground-aarch64-apple-darwin/Colab Playground.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Colab Playground.app"]
  end
end
