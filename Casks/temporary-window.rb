cask "temporary-window" do
  version "3.0.1"
  sha256 :no_check # Replace with actual checksum if possible

  url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-#{Hardware::CPU.arm? ? 'arm64' : 'x86_64'}.zip"
  name "TemporaryWindow"
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"

  depends_on formula: "macism"

  app "TemporaryWindow.app"
end
