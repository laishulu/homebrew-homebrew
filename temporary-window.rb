class TemporaryWindow < Formula
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"
  version "3.0.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
      sha256 "d1fc2b5d1826ddd8a72c4a50f01e75b5e930e620885200eea11b1b1cbe778d1e"
    else
      url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
      sha256 "234bcaab6c1a850bdcb5362d212dc05db63ed281393a886f2d85a7528d8a9b1f"
    end
  end

  depends_on "macism" # Declare dependency on macism formula

  def install
    # Extract the zip file and install the app to the Applications folder
    if OS.mac?
      system "unzip", "-q", cached_download, "-d", buildpath
      prefix.install "TemporaryWindow.app"
      # Create a symlink to the Applications folder (optional, for user convenience)
      (prefix/"Applications").install_symlink prefix/"TemporaryWindow.app"
    end
  end

  def caveats
    <<~EOS
      TemporaryWindow.app has been installed to:
        #{prefix}/TemporaryWindow.app

      You can also find it in your Applications folder as a symlink.
      To launch it, use:
        open #{prefix}/TemporaryWindow.app
    EOS
  end

  test do
    assert_predicate prefix/"TemporaryWindow.app", :exist?, "TemporaryWindow.app was not installed correctly."
  end
end
