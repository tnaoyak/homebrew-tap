cask "fuwari-secure" do
  version "1.0.2"
  sha256 "2257cd7a75ba9613adc29d5dd3411c92ac0e6d567394baecdf7a5db6eba6a1f5"

  url "https://github.com/tnaoyak/Fuwari-Secure/releases/download/v#{version}/Fuwari.dmg"
  name "Fuwari-Secure"
  desc "Floating screenshot like a sticky (Secure Edition)"
  homepage "https://github.com/tnaoyak/Fuwari-Secure"

  app "Fuwari-Secure.app"

  uninstall quit: "com.tnaoyak.Fuwari-Secure"

  zap trash: [
    "~/Library/Preferences/com.tnaoyak.Fuwari-Secure.plist",
    "~/Library/Caches/com.tnaoyak.Fuwari-Secure",
    "~/Library/Saved Application State/com.tnaoyak.Fuwari-Secure.savedState",
  ]

  caveats <<~EOS
    Fuwari-Secure is self-signed. If you see a message saying "Fuwari-Secure is damaged and cannot be opened", please run:
      xattr -cr /Applications/Fuwari-Secure.app
  EOS
end
