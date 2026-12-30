cask "xworkmate" do
  version "1.2.8"
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "ec054e226f0cb7dce2c47e5601f13c27da63c97ac56ef245b59a438c4722cc52",
         intel: "b75235342f0fd19797a0e1a941999679adbc11daebf22986a84b9fe64baa025d"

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
