cask "xconnect" do
  version "1.2.1"
  sha256 "c0b46a35e9cf7a44d038e631aad5105fcd431ebf301494eb1fd66bdac37f403c"

  url "https://dl.svc.plus/releases/xconnect/v1.2.1-43/xconnect.dmg"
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
