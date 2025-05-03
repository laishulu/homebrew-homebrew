class TemporaryWindow < Formula
  desc "Temporary Window for macOS Input Source Management"
  homepage "https://github.com/laishulu/macism"
  version "3.0.1"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-arm64.zip"
      sha256 "bb35ea596365db315cff3a98a29a496dc7afb8dc02029a68ac6c316eea58e8c5"
    else
      url "https://github.com/laishulu/macism/releases/download/v#{version}/TemporaryWindow-x86_64.zip"
      sha256 "2a9e785ad2e567d8c54c602bf7f343e962ad3b6b0eb691a8dc4393fbac575f00"
    end
  end

  depends_on "macism" # Declare dependency on macism formula

  def install
    # Extract the zip file and install the app to the Homebrew prefix
    if OS.mac?
      system "unzip", "-q", cached_download, "-d", buildpath
      prefix.install "TemporaryWindow.app"
      # Create a symlink to the Applications folder within the prefix (optional, for consistency)
      (prefix/"Applications").install_symlink prefix/"TemporaryWindow.app"
      # Attempt to create a symlink in the system-wide /Applications folder
      # This may require sudo permissions or user intervention if /Applications is not writable
      begin
        (Pathname.new("/Applications")).install_symlink prefix/"TemporaryWindow.app" unless (Pathname.new("/Applications/TemporaryWindow.app")).exist?
      rescue Errno::EACCES
        # If permission is denied, inform the user via caveats
        puts "Warning: Could not create symlink in /Applications due to permission issues."
      end
    end
  end

  def caveats
    <<~EOS
      TemporaryWindow.app has been installed to:
        #{prefix}/TemporaryWindow.app

      A symlink has been attempted in /Applications. If it failed due to permissions,
      you can manually create a symlink with:
        sudo ln -sf #{prefix}/TemporaryWindow.app /Applications/TemporaryWindow.app

      To launch the app, use:
        open #{prefix}/TemporaryWindow.app
      or double-click TemporaryWindow.app in /Applications if the symlink was created.
    EOS
  end

  test do
    assert_predicate prefix/"TemporaryWindow.app", :exist?, "TemporaryWindow.app was not installed correctly."
  end
end
