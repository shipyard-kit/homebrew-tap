cask "xworkmate" do
  version "1.2.9"
  sha256 "1e7b00165a9a0b72fc4e476e9465564de9e6c040463238cf85076f35b96a5c59"

  url "https://github.com/shipyard-products/xworkmate-app/releases/download/latest/XWorkmate-#{version}-x86_64.dmg"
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
