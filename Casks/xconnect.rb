cask "xconnect" do
  version "1.2.2"
  sha256 "855daccd97a4b2b4a6334a44c12239b4dc4228f3e8ad5c3492ed9d0f7bebb8b3"

  url "https://dl.xworktech.com/releases/xconnect/latest-52512369047-a4256e7/xconnect-latest-52512369047-a4256e7.dmg"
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
