class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.3/uah-1.23.3-aarch64-apple-darwin.tar.gz"
      sha256 "3560cebfd50d0da76dc23a3bfb48ac731232e5022d58416b3a2433b653ead7ac"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.3/uah-1.23.3-x86_64-apple-darwin.tar.gz"
      sha256 "a6c58da061a5de0773d7e09b83381753cf4375042639af886bb324f28846b9e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.3/uah-1.23.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "95063990af275bbff1584ce7dd6c3d96044601677f016e9a4f287505e5d4bc1c"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.3/uah-1.23.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "27a610a8cf24d2011629cb8384a2ac08a63c1694fcc0c08b4005e0674d6769c5"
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
