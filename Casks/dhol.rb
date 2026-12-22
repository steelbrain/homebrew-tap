cask "dhol" do
  version "0.1.1"
  sha256 "3137fccabba40c70c8d16665a85203334f983faf1896d3f89cf1df9f540a2f46"

  url "https://github.com/steelbrain/dhol.app/releases/download/v#{version}/Dhol.zip"
  name "Dhol"
  desc "On-device speech-to-text dictation"
  homepage "https://github.com/steelbrain/dhol.app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Dhol.app"

  zap trash: [
    "~/.cache/huggingface/hub/.locks/models--mlx-community--parakeet-tdt-0.6b-v3",
    "~/.cache/huggingface/hub/mlx-audio/mlx-community_parakeet-tdt-0.6b-v3",
    "~/.cache/huggingface/hub/models--mlx-community--parakeet-tdt-0.6b-v3",
    "~/Library/Caches/ai.aneesiqbal.dhol",
    "~/Library/HTTPStorages/ai.aneesiqbal.dhol",
    "~/Library/Preferences/ai.aneesiqbal.dhol.plist",
  ]
end
