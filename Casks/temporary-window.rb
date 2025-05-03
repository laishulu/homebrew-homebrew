cask "temporary-window" do
  version "3.0.2"

  on_arm do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
    sha256 "6f8637f0c4f247d972a73e291da97d062d18fbc16ae8a5e728254681fda03966"
  end

  on_intel do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
    sha256 "d94b248a27ef06adca5572229d2ab86ec6262e5f32dcdfb2c9c462cfd1b7e465"
  end

  name "TemporaryWindow"
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"

  depends_on formula: "macism"

  app "TemporaryWindow.app"
end
