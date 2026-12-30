cask "xworkmate" do
  version "1.2.9"
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "262a1f7b7105859d1e6bbbb4334281d2b10eefb93839f062636050e1dde9af3f",
         intel: "004ea5ae97dc57e4c755b2a4f38a53d7f62ca5eb457373b62cdef10ca4fa7dd6"

  on_arm do
    url "https://github.com/shipyard-products/xworkmate-app/releases/download/v#{version}/XWorkmate-#{version}-arm64.dmg"
  end
  on_intel do
    url "https://github.com/shipyard-products/xworkmate-app/releases/download/v#{version}/XWorkmate-#{version}-x86_64.dmg"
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
