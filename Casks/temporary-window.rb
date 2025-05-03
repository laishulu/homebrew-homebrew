cask "temporary-window" do
  version "3.0.2"

  on_arm do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
    sha256 "46eb95bd3ed0df2dcdffaed44dbd1711b21cd559f2bb68e77c3b12315a275a46"
  end

  on_intel do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
    sha256 "9e68d6e9584f357a92ea1dbef7f0a85e5ec447bc43d6f513c22973537c01fdcb"
  end

  name "TemporaryWindow"
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"

  depends_on formula: "macism"

  app "TemporaryWindow.app"
end
