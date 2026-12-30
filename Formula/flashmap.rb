class Flashmap < Formula
  desc "Local code intelligence for coding agents"
  homepage "https://github.com/TvogInc/FlashMap"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TvogInc/FlashMap/releases/download/v0.1.0/flashmap-macos-arm64"
      sha256 "b219fcb21b0af24c7da89939f7041ebccb3767fec65d94178946a05a3c2ccef8"
    else
      odie "FlashMap v0.1.0 does not provide an Intel macOS binary"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/TvogInc/FlashMap/releases/download/v0.1.0/flashmap-linux-x86_64"
      sha256 "f8a62f44d27b4d1ce02ffd1cdd7b68a8e9007b316285fb86446df0f37e53a068"
    else
      odie "FlashMap v0.1.0 only provides a Linux x86_64 binary"
    end
  end

  def install
    source = if OS.mac?
      "flashmap-macos-arm64"
    else
      "flashmap-linux-x86_64"
    end
    bin.install source => "flashmap"
  end

  test do
    assert_match "flashmap", shell_output("#{bin}/flashmap --version")
  end
end
