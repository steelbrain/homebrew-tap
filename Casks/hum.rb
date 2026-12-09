cask "hum" do
  version "0.1.0"
  sha256 "5d90c7334f1b22013c18389f4256c20970eee57c3cda4bf0fdcc5543f93280f0"

  url "https://github.com/steelbrain/hum/releases/download/v#{version}/Hum.zip"
  name "Hum"
  desc "Menu bar player for YouTube Music"
  homepage "https://github.com/steelbrain/hum"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Hum.app"

  zap trash: [
    "~/Library/Application Scripts/ai.aneesiqbal.Hum",
    "~/Library/Containers/ai.aneesiqbal.Hum",
  ]
end
