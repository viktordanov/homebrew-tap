class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.20.0/uah-1.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "089b66dca0198d9cb8f282f2dde22ed3bfb2f78f42bbe152845ea90f8cd5244f"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.20.0/uah-1.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "ea36a8349789eb426baf076c68e72ab833715f9b6f2bad3b6d5a4cc0758d671d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.20.0/uah-1.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b38d655a4f1d6a10be476356e90e278258eb2c39331d13629393ad8ba8d0b3c"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.20.0/uah-1.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd7cc43f70bb613df3a3f5af2a137f2b07a03ee8a729f837ae4e122ad8e67211"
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
