cask "xworkmate" do
  version "1.2.10"
  sha256 "fdceaf5cd9d522f73e911885467d8b3da701dd74c1d190f30e7db6e7d5fb2f58"

  url "https://dl.svc.plus/releases/xworkmate/v1.2.10/XWorkmate-1.2.10-arm64.dmg"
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
