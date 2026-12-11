# Rendered by .github/workflows/release.yml into HuxleyMc/homebrew-tap's Formula/droidtree.rb.
class Droidtree < Formula
  desc "Android emulators per git worktree, for coding agents"
  homepage "https://github.com/HuxleyMc/droidtree"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/HuxleyMc/droidtree/releases/download/v0.2.0/droidtree-0.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "eda8a4f6b724c8b19d45ef0b2f32ee624004dadc0a9e6eeb3537269a6c2871e1"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/HuxleyMc/droidtree/releases/download/v0.2.0/droidtree-0.2.0-x86_64-unknown-linux-musl.tar.gz"
    sha256 "d33a5a9bf89c81cbd2a4c58f091110bae21065db83740e09b2d99d6a42ef3390"
  end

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
