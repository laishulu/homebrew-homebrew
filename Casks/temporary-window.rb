cask "temporary-window" do
  version "3.0.4"

  on_arm do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
    sha256 "5972d92dc9ec631fd6085a70c87e150be4bde6d91fb13f4a0a60d5fbe16a254b"
  end

  on_intel do
    url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
    sha256 "960e7085f00ab1c2376cb2831fa301e9af6e14735f2ebfb2fee2b84677787729"
  end

  name "TemporaryWindow"
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"

  depends_on formula: "macism"

  app "TemporaryWindow.app"
end
