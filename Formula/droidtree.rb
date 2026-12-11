# Rendered by .github/workflows/release.yml into HuxleyMc/homebrew-tap's Formula/droidtree.rb.
class Droidtree < Formula
  desc "Android emulators per git worktree, for coding agents"
  homepage "https://github.com/HuxleyMc/droidtree"
  url "https://github.com/HuxleyMc/droidtree/releases/download/v0.1.0/droidtree-0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0"
  sha256 "e31ef95160b8b658a4b34ffbae7350ac4c4af788234b04b02cb597d4fc616564"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "droidtree"
  end

  def caveats
    <<~EOS
      Teach Claude Code to use droidtree:
        droidtree skill install
      Check the Android SDK and tools:
        droidtree doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/droidtree --version")
  end
end
