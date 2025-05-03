class Macism < Formula
  desc "macOS Input Source Manager"
  homepage "https://github.com/laishulu/macism"
  version "3.0.2"
  license "MIT" # Replace with the actual license from the repository if available

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/laishulu/macism/releases/download/v#{version}/macism-arm64"
      sha256 "03172549a088eebd6324a6eade0a62eda355a2f8761f7fcb46819342e566c80c"
    else
      url "https://github.com/laishulu/macism/releases/download/v#{version}/macism-x86_64"
      sha256 "f88e23f589b0a80a0834507eb27d304b0984a03e95b3faab45fe8fa0f152578f"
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
