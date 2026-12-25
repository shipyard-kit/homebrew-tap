cask "xconnect" do
  version "1.2.1"
  sha256 "c34119ea3e3baaa6acddca636a6ed728cc2ca412bf4030c1cfec7fff52af0061"

  url "https://dl.svc.plus/releases/xconnect/latest-51711359002-c34c224/xconnect.dmg"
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
