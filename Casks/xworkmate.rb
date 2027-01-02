cask "xworkmate" do
  version "1.2.11"
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "01d812004c89cec7d56fbade07f095ba1a1ec0fbcf21dac57e50b5ecbb1d829c",
         intel: "eac7ca1c07efd33438a629869fb86b518ed706a5a37269e2de0850d9fa4fdd58"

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
