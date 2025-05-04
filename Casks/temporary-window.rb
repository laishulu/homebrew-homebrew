cask "temporary-window" do
  version "3.0.3"

  on_arm do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
    sha256 "2cbdca6f004dc2c08799704f77c885608409909ca73718888b735610dc4b0cfd"
  end

  on_intel do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
    sha256 "e55c923f673a4dc70a42e33b9f258c9e99b36a92934218c43a20b58fc0c0dc04"
  end

  name "TemporaryWindow"
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"

  depends_on formula: "macism"

  app "TemporaryWindow.app"
end
