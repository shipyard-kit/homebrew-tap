cask "xworkmate" do
  version "1.2.7"
  sha256 "387b97f1cd376221377fd09932f7e495da4e7a7d22951a6a9892d31c9b99d8f5"

  url "https://dl.svc.plus/releases/xworkmate/v1.2.7/XWorkmate-1.2.7-arm64.dmg"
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
