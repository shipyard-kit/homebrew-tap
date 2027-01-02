cask "xworkmate" do
  version "1.2.10"
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "02ad49666e65955d19a113cd2a5a8837cd7604112e229cb89b504ac7b5656b54",
         intel: "5dd75474ae1db2fb1b35ea79939f337e2b4a5c27a8fcbfa0d5329bcb0ac400f9"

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
