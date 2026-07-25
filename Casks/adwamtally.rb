cask "adwamtally" do
  version "1.0.0"
  sha256 "a799d42cbaa3bf5882bbbced2de07514dcfd5bfcf844115da78c6b9ec6e95cd3"

  url "https://github.com/aminehmida/AdwamTally/releases/download/v#{version}/AdwamTally.zip"
  name "Adwam Tally"
  desc "Menu-bar tally counter for dhikr (tasbih) counting"
  homepage "https://github.com/aminehmida/AdwamTally"

  depends_on macos: ">= :sonoma"

  app "AdwamTally.app"

  caveats <<~EOS
    AdwamTally is self-signed, not notarized. If macOS refuses to open it,
    right-click the app and choose Open, or run:
      xattr -d com.apple.quarantine "#{appdir}/AdwamTally.app"

    The global modifier-key taps need Accessibility permission:
    System Settings > Privacy & Security > Accessibility > enable AdwamTally.
    Re-check the toggle after upgrades (re-signing can reset the grant).
  EOS
end
