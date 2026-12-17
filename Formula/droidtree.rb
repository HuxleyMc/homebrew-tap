# Rendered by .github/workflows/release.yml into HuxleyMc/homebrew-tap's Formula/droidtree.rb.
class Droidtree < Formula
  desc "Android emulators per git worktree, for coding agents"
  homepage "https://github.com/HuxleyMc/droidtree"
  version "0.2.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/HuxleyMc/droidtree/releases/download/v0.2.1/droidtree-0.2.1-aarch64-apple-darwin.tar.gz"
    sha256 "b226aeb310cde501aa05e7b8637078351c67409c55fb7f0ac0932ef13e3a3d76"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/HuxleyMc/droidtree/releases/download/v0.2.1/droidtree-0.2.1-x86_64-unknown-linux-musl.tar.gz"
    sha256 "039c24abc7aeac71a1546504a03ed8b959d91e1669aee50d0228d0534db6c617"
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
