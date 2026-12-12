class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.21.0/uah-1.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "046c17e67b5943990678e3381bef8ef15c71fbd9532c0ae192dab7c528009177"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.21.0/uah-1.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "848034b2f9afbaf5fb690d54cd3c6fdca7f74ebf5a28ec86d1b3f60b60a4f3f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.21.0/uah-1.21.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "075558b1fa4769a2cbb95ca96bd60a6828503f92009ef7d971c1285dec7b1575"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.21.0/uah-1.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6bcb3f44312eb6667910dd2ba20fdeaf4832434e552ab33bf04b0a4624d49f37"
    end
  end

  def install
    bin.install "uah"
    generate_completions_from_executable(bin/"uah", "completion")
  end

  def caveats
    <<~EOS
      uah signs in with your ChatGPT login through the Codex CLI: run `codex login`.
      On Linux, the sandbox needs bubblewrap (bwrap) from your distribution.
      `uah doctor` checks the setup.
    EOS
  end

  test do
    assert_match "uah version v#{version}", shell_output("#{bin}/uah --version")
  end
end
