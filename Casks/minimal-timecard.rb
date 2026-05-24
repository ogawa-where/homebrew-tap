cask "minimal-timecard" do
  version "1.0.1"
  sha256 "05d5ce603bd1df8f1d9cbcde29ef1253d261f13bf2f95d2a7de2d781f16c1035"

  url "https://github.com/ogawa-where/minimal-timecard-mac/releases/download/v#{version}/MinimalTimecard.zip"
  name "MinimalTimecard"
  desc "Ultra-simple menu bar timecard app for macOS"
  homepage "https://github.com/ogawa-where/minimal-timecard-mac"

  depends_on macos: ">= :sequoia"

  app "MinimalTimecard.app"

  caveats <<~EOS
    MinimalTimecard is not signed with an Apple Developer ID.
    On first launch, right-click the app and select "Open" to bypass Gatekeeper.
    Alternatively, run:
      xattr -cr /Applications/MinimalTimecard.app
  EOS
end
