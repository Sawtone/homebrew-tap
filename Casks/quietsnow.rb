cask "quietsnow" do
  version "1.0.1"
  sha256 "26d646a6182ff0f013d7b119b4851093cf1124a8df153a9e8d89818e6b629511"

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

  zap trash: [
    "~/Library/Application Support/QuietSnow",
    "~/Library/Preferences/local.quietsnow.QuietSnow.plist",
  ]
end
