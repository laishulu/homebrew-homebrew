cask "temporary-window" do
  version "3.0.3"

  on_arm do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
    sha256 "43f5068db802f853b5cfb792e876a2d07bb51243c837dac9c709d1d18cc551ba"
  end

  on_intel do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
    sha256 "3c77dd746a01fb5dd132b0f588e686b43f5de19edbba966eefb1cd31201a191d"
  end

  name "TemporaryWindow"
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"

  depends_on formula: "macism"

  app "TemporaryWindow.app"
end
