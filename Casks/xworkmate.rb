cask "xworkmate" do
  version "1.2.10"
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "2e65c7652e3123552ce26adb92fabd8a2432efa80bb739997af5c2e1a31385d9",
         intel: "df7c6b0f94b76f796406ad5a80e651e74654de3170d109514980f929bdbb9aa6"

  on_arm do
    url "https://github.com/shipyard-products/xworkmate-app/releases/download/v2027-01-01/XWorkmate-#{version}-arm64.dmg"
  end
  on_intel do
    url "https://github.com/shipyard-products/xworkmate-app/releases/download/v2027-01-01/XWorkmate-#{version}-x86_64.dmg"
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
