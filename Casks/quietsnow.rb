cask "quietsnow" do
  version "1.0.2"
  sha256 "a1118af9dd5a92c93d87640af4dbfe9aa78eb7f1a3efdc8e270478f9206a1a39"

  url "https://github.com/Sawtone/QuietSnow/releases/download/v#{version}/QuietSnow-v#{version}.dmg"
  name "QuietSnow"
  desc "Calm, low-power native macOS desktop snow and 4-edge pixel companion"
  homepage "https://github.com/Sawtone/QuietSnow"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "QuietSnow.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/QuietSnow.app"]
  end

  uninstall quit: "local.quietsnow.QuietSnow"

  zap trash: [
    "~/Library/Application Support/QuietSnow",
    "~/Library/Preferences/local.quietsnow.QuietSnow.plist",
  ]
end
