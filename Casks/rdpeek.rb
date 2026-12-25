cask "rdpeek" do
  version "1.5.0"
  sha256 "7e972ec4fc69532dff3d133996e7ad4b7fd792d0c72f6a03ed8418b55a6d010d"

  url "https://github.com/steelbrain/RDPeek/releases/download/v#{version}/RDPeek.zip"
  name "RDPeek"
  desc "Remote Desktop Protocol client"
  homepage "https://rdpeek.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "RDPeek.app"

  zap trash: [
    "~/Library/Application Scripts/ai.aneesiqbal.rdpeek",
    "~/Library/Containers/ai.aneesiqbal.rdpeek",
    "~/Library/Preferences/ai.aneesiqbal.rdpeek.plist",
    "~/Library/Saved Application State/ai.aneesiqbal.rdpeek.savedState",
  ]
end
