cask "alacritty" do
  version "0.17.0"
  sha256 "ad8d7de35fb38e43184776cac6dfee05ca325caa0b6639a06a55e54e4b026620"

  url "https://github.com/alacritty/alacritty/releases/download/v#{version}/Alacritty-v#{version}.dmg"
  name "Alacritty"
  desc "GPU-accelerated terminal emulator"
  homepage "https://github.com/alacritty/alacritty"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Alacritty.app"

  postflight_steps do
    if_path_exists "{{appdir}}/Alacritty.app/Contents/Resources/completions/alacritty.bash" do
      mkdir_p "{{HOMEBREW_PREFIX}}/etc/bash_completion.d"
      copy "{{appdir}}/Alacritty.app/Contents/Resources/completions/alacritty.bash",
           "{{HOMEBREW_PREFIX}}/etc/bash_completion.d/alacritty.bash"
    end

    if_path_exists "{{appdir}}/Alacritty.app/Contents/Resources/completions/alacritty.fish" do
      mkdir_p "{{HOMEBREW_PREFIX}}/share/fish/vendor_completions.d"
      copy "{{appdir}}/Alacritty.app/Contents/Resources/completions/alacritty.fish",
           "{{HOMEBREW_PREFIX}}/share/fish/vendor_completions.d/alacritty.fish"
    end

    if_path_exists "{{appdir}}/Alacritty.app/Contents/Resources/completions/_alacritty" do
      mkdir_p "{{HOMEBREW_PREFIX}}/share/zsh/site-functions"
      copy "{{appdir}}/Alacritty.app/Contents/Resources/completions/_alacritty",
           "{{HOMEBREW_PREFIX}}/share/zsh/site-functions/_alacritty"
    end

    if_path_exists "{{appdir}}/Alacritty.app/Contents/Resources/alacritty.1.gz" do
      mkdir_p "{{HOMEBREW_PREFIX}}/share/man/man1"
      copy "{{appdir}}/Alacritty.app/Contents/Resources/alacritty.1.gz",
           "{{HOMEBREW_PREFIX}}/share/man/man1/alacritty.1.gz"
    end

    if_path_exists "{{appdir}}/Alacritty.app/Contents/Resources/alacritty.5.gz" do
      mkdir_p "{{HOMEBREW_PREFIX}}/share/man/man5"
      copy "{{appdir}}/Alacritty.app/Contents/Resources/alacritty.5.gz",
           "{{HOMEBREW_PREFIX}}/share/man/man5/alacritty.5.gz"
    end

    if_path_exists "{{appdir}}/Alacritty.app/Contents/Resources/alacritty-bindings.5.gz" do
      mkdir_p "{{HOMEBREW_PREFIX}}/share/man/man5"
      copy "{{appdir}}/Alacritty.app/Contents/Resources/alacritty-bindings.5.gz",
           "{{HOMEBREW_PREFIX}}/share/man/man5/alacritty-bindings.5.gz"
    end

    if_path_exists "{{appdir}}/Alacritty.app/Contents/Resources/alacritty-msg.1.gz" do
      mkdir_p "{{HOMEBREW_PREFIX}}/share/man/man1"
      copy "{{appdir}}/Alacritty.app/Contents/Resources/alacritty-msg.1.gz",
           "{{HOMEBREW_PREFIX}}/share/man/man1/alacritty-msg.1.gz"
    end
  end

  zap trash: [
    "~/.config/alacritty",
    "~/Library/Preferences/com.electron.alacritty.plist",
    "~/Library/Saved Application State/com.electron.alacritty.savedState",
  ]

  caveats <<~EOS
    Warning: This version of Alacritty is not signed or notarized
    with an Apple Developer ID.

    macOS Gatekeeper may block the application from opening because
    it is not notarized. Only install this application if you trust
    its source.
  EOS
end
