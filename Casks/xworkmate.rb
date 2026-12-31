cask "xworkmate" do
  version "1.2.10"
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "3fc27441547059fc60b96c6746d08d76a3e25176ec0c3747885a6b63833f2735",
         intel: "08c84a3be4a7b4c854dc602ac671d7b03d8438df0b3b63b16f2cd11c28df60f4"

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
