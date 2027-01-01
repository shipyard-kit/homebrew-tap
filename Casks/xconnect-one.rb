cask "xconnect-one" do
  version "2027-01-01"
  sha256 "75541ee2c1ae806cb09b7c5064379d3db083eb2754f5b1e5cef7664e861120d2"

  url "https://dl.xworktech.com/releases/xconnect-one/v2027-01-01/xconnect-one-macos-arm64.dmg"
  name "XConnect-One"
  desc "Unified AI workspace CLI, desktop app, and zero-lab runtime"
  homepage "https://github.com/shipyard-products/xconnect-one"

  depends_on :macos

  app "XConnect-One.app"
end
