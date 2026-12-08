cask "colab-playground" do
  version "0.7.0"
  sha256 "55de6ccb664c340dcf571e5b1f491966bf889c75c3c7867a31bf934ee9e8e166"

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
