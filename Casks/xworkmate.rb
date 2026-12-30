cask "xworkmate" do
  version "1.2.8"
  sha256 "ec054e226f0cb7dce2c47e5601f13c27da63c97ac56ef245b59a438c4722cc52"

  url "https://dl.svc.plus/releases/xworkmate/v1.2.8/XWorkmate-1.2.8-arm64.dmg"
  name "XWorkmate"
  desc "Desktop-first AI workspace shell"
  homepage "https://github.com/shipyard-products/xworkmate-app"

  depends_on :macos

  app "XWorkmate.app"

  zap trash: [
    "~/Library/Application Support/plus.svc.xworkmate",
    "~/Library/Caches/plus.svc.xworkmate",
    "~/Library/Preferences/plus.svc.xworkmate.plist",
    "~/Library/Saved Application State/plus.svc.xworkmate.savedState",
  ]
end
