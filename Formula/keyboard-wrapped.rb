class KeyboardWrapped < Formula
  desc "Offline key counts and annual keyboard heatmaps for macOS"
  homepage "https://github.com/ZhaoyanFang00111/Keyboard-Wrapped"
  url "https://github.com/ZhaoyanFang00111/Keyboard-Wrapped/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "749e515c79f0e7c3c05c5312826417c88e73bb0838e79ec967462474a784931c"
  license "MIT"

  depends_on "rust" => :build
  depends_on macos: :ventura

  def install
    system "/bin/zsh", "macos/build.zsh"
    prefix.install "target/macos/Keyboard Wrapped.app"
    bin.install_symlink prefix/"Keyboard Wrapped.app/Contents/Helpers/keyboard-wrapped"
    (bin/"keyboard-wrapped-app").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_prefix}/Keyboard Wrapped.app"
    SH
  end

  def caveats
    <<~EOS
      Launch the menu bar app with keyboard-wrapped-app.
      Choose Start Recording and grant Input Monitoring to Keyboard Wrapped.
      Disable Open at Login and quit before uninstalling or upgrading.
    EOS
  end

  test do
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", prefix/"Keyboard Wrapped.app"
    system bin/"keyboard-wrapped", "demo", "2024"
    assert_match "Keyboard Wrapped", (testpath/"keyboard-wrapped-2024-demo.html").read
  end
end
