cask "xworkmate" do
  version "1.2.10"
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "a8b820acb996a6e99a0496d5ecd35d87afbd77c1a0948e8b55fcc2bb730f8726",
         intel: "de30dda3d037b821e7c50a82850cf479ecfa7cd6802c1ecebcdaab39cf0669e7"

  on_arm do
    url "https://github.com/shipyard-products/xworkmate-app/releases/download/latest/XWorkmate-#{version}-arm64.dmg"
  end
  on_intel do
    url "https://github.com/shipyard-products/xworkmate-app/releases/download/latest/XWorkmate-#{version}-x86_64.dmg"
  end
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
