class Flashmap < Formula
  desc "Local code intelligence for coding agents"
  homepage "https://github.com/TvogInc/FlashMap"
  url "https://github.com/TvogInc/FlashMap/releases/download/v0.1.0/flashmap-macos-arm64"
  sha256 "b219fcb21b0af24c7da89939f7041ebccb3767fec65d94178946a05a3c2ccef8"
  license "MIT"

  def install
    bin.install "flashmap-macos-arm64" => "flashmap"
  end

  test do
    assert_match "flashmap", shell_output("#{bin}/flashmap --version")
  end
end
