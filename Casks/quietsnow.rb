cask "quietsnow" do
  version "1.1.0"
  sha256 "20f656001efb443f52b0d75891d61210b0f9131d6d8847e442a7e423b4546f19"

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
