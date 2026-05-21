class Macism < Formula
  desc "macOS Input Source Manager"
  homepage "https://github.com/laishulu/macism"
  version "3.1.0"
  license "MIT" # Replace with the actual license from the repository if available

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/laishulu/macism/releases/download/v#{version}/macism-arm64"
      sha256 "df93853b44e48a0c5e7f564a28c890b0cd0dc75daa71ce828cd9cb856a026933"
    else
      url "https://github.com/laishulu/macism/releases/download/v#{version}/macism-x86_64"
      sha256 "6fa873b1dc9445e0fc107d99d3603948eea746e282d45f274434085a5e1bd433"
    end
  end

  # Ensure the formula only runs on macOS
  depends_on :macos

  def install
    # Install the appropriate binary based on architecture, renaming to 'macism'
    bin.install "macism-arm64" => "macism" if OS.mac? && Hardware::CPU.arm?
    bin.install "macism-x86_64" => "macism" if OS.mac? && !Hardware::CPU.arm?
  end

  def caveats
    <<~EOS
      macism has been installed as a command-line tool.
      For more information on usage, see the project documentation:
        #{homepage}

      If you are using macism with TemporaryWindow.app, ensure it is installed separately.
    EOS
  end

  test do
    # Test that macism binary runs and outputs something meaningful (e.g., help or version)
    assert_match(/macism/, shell_output("#{bin}/macism 2>&1", 0))
  end
end
