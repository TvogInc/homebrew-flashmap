cask "flashmap" do
  version :latest
  sha256 :no_check

  url "https://github.com/TvogInc/FlashMap/releases/latest/download/FlashMap-macos-arm64-app.zip"
  name "FlashMap"
  desc "Local code intelligence for coding agents"
  homepage "https://github.com/TvogInc/FlashMap"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "FlashMap.app"
end
