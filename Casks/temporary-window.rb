cask "temporary-window" do
  version "3.0.8"

  on_arm do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
    sha256 "a59cb163ff5c7a95057f2a67477a76ee5f362d42ce81fe9a5199f302b4976f4b"
  end

  on_intel do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
    sha256 "7dd16f13a25cb60ecc13e00feb24b9931aaf6cec5caea6258308ba459139cf9a"
  end

  name "TemporaryWindow"
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"

  depends_on formula: "macism"

  app "TemporaryWindow.app"
end
