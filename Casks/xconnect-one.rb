cask "xconnect-one" do
  version "2026-12-31"
  sha256 "c87f35620cf361c6e22c750b7016d479bb179f8e309d0f0987d199582c54e2a4"

  url "https://dl.svc.plus/releases/xconnect-one/v2026-12-31/xconnect-one-macos-arm64.dmg"
  name "XConnect-One"
  desc "Unified AI workspace CLI, desktop app, and zero-lab runtime"
  homepage "https://github.com/shipyard-products/xconnect-one"

  depends_on :macos

  app "XConnect-One.app"
end
