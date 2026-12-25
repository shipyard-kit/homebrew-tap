cask "xconnect" do
  version "1.2.1"
  sha256 "8cc7405a098dba030fca6cba3c817cbf6496843d796260a42a80bd9c7f682364"

  url "https://dl.svc.plus/releases/xconnect/latest-51761925783-3772c3c/xconnect.dmg"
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
