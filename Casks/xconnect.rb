cask "xconnect" do
  version "1.2.1"
  sha256 "5746071c509ea32e8ca83c38cf4036238140ff034ae23ac0f02f9c9f4f68ee2d"

  url "https://dl.svc.plus/releases/xconnect/latest-51028121312-bb4d08d/xconnect.dmg"
  name "XConnect-APP"
  desc "Cross-platform secure connectivity and workspace client"
  homepage "https://github.com/shipyard-products/xconnect-app"

  depends_on :macos

  app "XConnect.app"

  zap trash: [
    "~/Library/Application Support/plus.svc.xconnect",
    "~/Library/Caches/plus.svc.xconnect",
    "~/Library/Preferences/plus.svc.xconnect.plist",
    "~/Library/Saved Application State/plus.svc.xconnect.savedState",
  ]
end
