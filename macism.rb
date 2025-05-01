class Macism < Formula
  desc "MacOS Input Source Manager"
  homepage "https://github.com/laishulu/macism"
  version "2.1.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/laishulu/macism/releases/download/v#{version}/macism-arm64"
      sha256 "c15f40feb3e9efda311a38649b1d1ba75c0122107448832977241fa08b3b2695"
    else
      url "https://github.com/laishulu/macism/releases/download/v#{version}/macism-x86_64"
      sha256 "c37d54eff7684efc5a1700732c9e908f7dbe07fec950dd527c725099f79c66ff"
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
