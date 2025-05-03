class TemporaryWindow < Formula
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"
  version "3.0.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
      sha256 "fc9c105a28fb47b3639790b2d3b3ad0e752f10be10a36e874e745baee0195b6e"
    else
      url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
      sha256 "b9103d59afe73ce3708cc6c9b54a7a1bda51cec3317ae8da1c361f020f848b05"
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
