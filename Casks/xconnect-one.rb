cask "xconnect-one" do
  version "0.1.26"
  sha256 "166ec03bcee3993e7671218eb7a5d3cafc727e185f6b183628cb1b5c99750434"

  url "https://dl.svc.plus"
  name "XConnect-One"
  desc "Unified AI workspace CLI, desktop app, and zero-lab runtime"
  homepage "https://github.com/shipyard-products/xconnect-one"

  depends_on :macos

  app "XConnect-One.app"
end
