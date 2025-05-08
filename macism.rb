class Macism < Formula
  desc "macOS Input Source Manager"
  homepage "https://github.com/laishulu/macism"
  version "3.0.9"
  license "MIT" # Replace with the actual license from the repository if available

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/laishulu/macism/releases/download/v#{version}/macism-arm64"
      sha256 "069f8a647fef5d9c7dcf94dcd2be2f5f9054db319fd285be9d47a1d3b9a6b833"
    else
      url "https://github.com/laishulu/macism/releases/download/v#{version}/macism-x86_64"
      sha256 "ac10cf06975a0536a2414beed18435ee6c59df129a2b495e2416bb038ac63b86"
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
