cask "xconnect-one" do
  version "0.1.27"
  sha256 "1a1620e8fbd881c38bc4105d54c8bb436cbcd4f1d51b5c345e3665ed501baec9"

  url "https://dl.svc.plus/releases/xconnect-one/v0.1.27/xconnect-one-macos-arm64.dmg"
  name "XConnect-One"
  desc "Unified AI workspace CLI, desktop app, and zero-lab runtime"
  homepage "https://github.com/shipyard-products/xconnect-one"

  depends_on :macos

  app "XConnect-One.app"
end
