cask "xworkmate" do
  version "1.2.11"
  sha256 "1d344eebae0723d4a8723432710b54abdd9bc52e01405d79dbeba12dc20f49e2"

  url "https://dl.xworktech.com/releases/xworkmate/v1.2.11/XWorkmate-1.2.11-arm64.dmg"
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
