cask "xworkmate" do
  version "1.2.11"
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "b05002b2fbf63c42e9b7fea75eac67138970b36d6e3283c9c909f9dc19ef04bf",
         intel: "95d6419e8ba258e08211c37d3586a3803fd665911ad2565865e6ae34048e4605"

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
