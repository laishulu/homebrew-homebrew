class Macism < Formula
  desc "macOS Input Source Manager"
  homepage "https://github.com/laishulu/macism"
  version "3.0.10"
  license "MIT" # Replace with the actual license from the repository if available

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/laishulu/macism/releases/download/v#{version}/macism-arm64"
      sha256 "643d3c4a2681d1c3eea908bfe840cedafc680a4ca23b35a9a4d3580f8715cd09"
    else
      url "https://github.com/laishulu/macism/releases/download/v#{version}/macism-x86_64"
      sha256 "262772dd9345c1f54a450a4c4f8727155e59e8845ada2922646301f8652c8ce7"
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
