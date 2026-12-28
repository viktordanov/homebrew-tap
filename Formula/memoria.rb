class Memoria < Formula
  desc "Keeps project documentation connected to the code it explains"
  homepage "https://github.com/viktordanov/homebrew-tap"
  archive_arch = Hardware::CPU.arm? ? "aarch64" : "x86_64"
  url "https://github.com/viktordanov/homebrew-tap/releases/download/memoria-v0.10.0/" \
      "memoria-v0.10.0-#{archive_arch}-apple-darwin.tar.gz"
  arm64_sha256 = "5de16abf1fd5b140b190b9f8b979333fd364871e4517ab6c942e699c595776bc"
  x86_64_sha256 = "8325f4d7e2c33385bfaa60f752c2bad602002e53e01ab0c674addc049805f046"
  sha256 Hardware::CPU.arm? ? arm64_sha256 : x86_64_sha256
  license "MIT"

  depends_on macos: :ventura

  def install
    bin.install "memoria"
  end

  test do
    assert_match "memoria 0.10.0", shell_output("#{bin}/memoria --version")
  end
end
