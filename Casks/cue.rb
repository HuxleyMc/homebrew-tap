# Rendered by .github/workflows/release.yml into HuxleyMc/homebrew-tap's Casks/cue.rb.
cask "cue" do
  version "0.1.0"
  sha256 "8c8bd1e3f2d321fdb6629a289cfcc6698eb458941f069c14b2f51eb61d0a2385"

  url "https://github.com/HuxleyMc/cue/releases/download/v#{version}/Cue-#{version}-macos.zip"
  name "Cue"
  desc "Menu bar app to save, find and reuse prompts"
  homepage "https://github.com/HuxleyMc/cue"

  depends_on macos: ">= :big_sur"

  app "Cue.app"

  uninstall quit: "io.github.huxleymc.cue"

  zap trash: "~/Library/Application Support/Cue"

  caveats <<~EOS
    Cue isn't notarized by Apple, so macOS blocks it the first time you open it.
    Open System Settings > Privacy & Security and choose Open Anyway next to Cue.

    Cue then asks for Accessibility, which it needs to read your selection and paste.
    After an update, turn Cue off and on again under Accessibility if saving stops working.
  EOS
end
