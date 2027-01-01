cask "xworkmate" do
  version "2027-01-01"
  sha256 "2e65c7652e3123552ce26adb92fabd8a2432efa80bb739997af5c2e1a31385d9"

  url "https://dl.xworktech.com/releases/xworkmate/v2027-01-01/XWorkmate-1.2.10-arm64.dmg"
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
