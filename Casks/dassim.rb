# Homebrew cask for DasSim.
#
# The placeholders are filled by .github/workflows/release.yml, which knows the
# zip's checksum. tap.yml copies the rendered file into probaldas/homebrew-tap
# as Casks/dassim.rb when a release is published.
#
# Users install with:  brew install --cask probaldas/tap/dassim
# and into their own Applications folder with:  --appdir=~/Applications
cask "dassim" do
  version "1.1.0"
  sha256 "e540649dc719d18859ddc5a5d4531dc53ae77427323239a41f816ce32702c046"

  url "https://github.com/probaldas/das-sim/releases/download/v#{version}/DasSim-#{version}.zip"
  name "DasSim"
  desc "Desktop simulator for M5Stack StopWatch firmware"
  homepage "https://github.com/probaldas/das-sim"

  livecheck do
    url :url
    strategy :github_latest
  end

  # DasSim builds the user's firmware for the Mac when it opens it: PlatformIO
  # drives the build and the result links against Homebrew's SDL2.
  depends_on formula: ["platformio", "sdl2"]
  depends_on :macos

  app "DasSim.app"

  # Removes DasSim's own data on `brew uninstall --zap`: its targets and
  # build output, and its settings. The user's firmware folders are never touched.
  zap trash: [
    "~/Library/Application Support/DasSim",
    "~/Library/Preferences/dev.dassim.DasSim.plist",
  ]
end
