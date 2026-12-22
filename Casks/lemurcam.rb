cask "lemurcam" do
  version "1.8"
  sha256 "b609d42402345a56747d3ec0af9efd51bd317118de0cf559c3229dad4a8074f8"

  url "https://github.com/steelbrain/LemurCam/releases/download/v#{version}/LemurCam.zip"
  name "LemurCam"
  desc "Virtual webcam for RTSP and ONVIF IP cameras"
  homepage "https://lemur.cam/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "LemurCam.app"

  zap trash: [
    "~/Library/Application Scripts/2KG9772KH6.cam.lemur.app",
    "~/Library/Application Support/LemurCam",
    "~/Library/Caches/cam.lemur.app",
    "~/Library/Group Containers/2KG9772KH6.cam.lemur.app",
    "~/Library/HTTPStorages/cam.lemur.app",
    "~/Library/Preferences/cam.lemur.app.plist",
  ]
end
