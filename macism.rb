class Macism < Formula
  desc "MacOS Input Source Manager"
  homepage "https://github.com/laishulu/macism"
  version "2.0.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/laishulu/macism/releases/download/v#{version}/macism-arm64"
      sha256 "c29ebbff34750dcd27fa2d46d6f5f47bb1b1e84ffb3eccd6548e9b403237245f"
    else
      url "https://github.com/laishulu/macism/releases/download/v#{version}/macism-x86_64"
      sha256 "4ec8365ae5cc8af829f38e767093c8d92f7eeac0034d84e7e0d730df07fa42b1"
    end
  end

  def install
    bin.install "macism-arm64" => "macism" if OS.mac? && Hardware::CPU.arm?
    bin.install "macism-x86_64" => "macism" if OS.mac? && !Hardware::CPU.arm?
  end

  test do
    system "#{bin}/macism"
  end
end
