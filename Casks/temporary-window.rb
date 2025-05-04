cask "temporary-window" do
  version "3.0.5"

  on_arm do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
    sha256 "cfd9b158d30bdd03ea02186c0539d41222806c1f3823b556e14d9bb94af0a795"
  end

  on_intel do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
    sha256 "5b93864dc1a25b7eab21a4d9663e13bbae162979664f0e5550b498c4dfa75d61"
  end

  name "TemporaryWindow"
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"

  depends_on formula: "macism"

  app "TemporaryWindow.app"
end
