class TemporaryWindow < Formula
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"
  version "3.0.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
      sha256 "dbdd00fb9c674f19e42d4b0a3970f66169feaad19a7b4b2ce5ec71f6b2b6a48e"
    else
      url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
      sha256 "96cd49373dda0304ce876b36216f371243e5946287ad680a2ea1b08215d60fe2"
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
