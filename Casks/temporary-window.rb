cask "temporary-window" do
  version "3.0.7"

  on_arm do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
    sha256 "10090a2bc4b98fd415817272606f77de0df3593432336c8e04a0e1837dadaec2"
  end

  on_intel do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
    sha256 "15eff4d262f4fbee256128dbbdbd2d947759b64500da3f0957d2c6749db28026"
  end

  name "TemporaryWindow"
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"

  depends_on formula: "macism"

  app "TemporaryWindow.app"
end
