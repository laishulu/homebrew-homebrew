cask "temporary-window" do
  version "3.0.6"

  on_arm do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
    sha256 "fb2fdc4061ccbc6a4e329f59dbb838bccb451a7d7ece89d1a9c5ccdacf71f71e"
  end

  on_intel do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
    sha256 "5838f7f649d9a39082541307995bedb8db9685ad7f20c68411342bfbe6d2b4ce"
  end

  name "TemporaryWindow"
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"

  depends_on formula: "macism"

  app "TemporaryWindow.app"
end
