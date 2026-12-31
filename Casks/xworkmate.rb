cask "xworkmate" do
  version "1.2.10"
  sha256 "ff2caf34f4243e2b8b1cf20c6473e4f12380a01708eb7a5a00c3dbbdb55b9886"

  url "https://github.com/shipyard-products/xworkmate-app/releases/download/v2026-12-31/XWorkmate-#{version}-x86_64.dmg"
  name "XWorkmate"
  desc "Desktop-first AI workspace shell"
  homepage "https://github.com/shipyard-products/xworkmate-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "XWorkmate.app"

  zap trash: [
    "~/Library/Application Support/plus.svc.xworkmate",
    "~/Library/Caches/plus.svc.xworkmate",
    "~/Library/Preferences/plus.svc.xworkmate.plist",
    "~/Library/Saved Application State/plus.svc.xworkmate.savedState",
  ]
end
