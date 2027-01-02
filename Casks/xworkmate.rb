cask "xworkmate" do
  version "1.2.11"
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "1d344eebae0723d4a8723432710b54abdd9bc52e01405d79dbeba12dc20f49e2",
         intel: "ab64d8a793711c2616230eabb3236ec37d4d3c5e590844c0fefc16f0380c7481"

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
