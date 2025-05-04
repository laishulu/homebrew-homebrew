cask "temporary-window" do
  version "3.0.6"

  on_arm do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
    sha256 "ee4aef934309a11125d898d1108f88dea4100c44058b0c4db9af91c3e00c11b5"
  end

  on_intel do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
    sha256 "227fe4c8da348075652146d78d0ed894d6869720a3c2244587b7a45de09ce611"
  end

  name "TemporaryWindow"
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"

  depends_on formula: "macism"

  app "TemporaryWindow.app"
end
