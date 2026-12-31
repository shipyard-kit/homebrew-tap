cask "xworkmate" do
  version "1.2.10"
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "fdceaf5cd9d522f73e911885467d8b3da701dd74c1d190f30e7db6e7d5fb2f58",
         intel: "ca85a4ec935d153c4e6c7037a5086dc819a23cd2c5f9f0d46853b0d58719575d"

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
