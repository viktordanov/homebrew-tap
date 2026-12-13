class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.22.1/uah-1.22.1-aarch64-apple-darwin.tar.gz"
      sha256 "e575b3b667c28bc9eaf1f5d2a12106196feec6ddfb286d7ac26a88e584378a96"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.22.1/uah-1.22.1-x86_64-apple-darwin.tar.gz"
      sha256 "6bef52dd8d45b8e5f6caf5e54b204ff396a65e56a999afa7632799f694859d6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.22.1/uah-1.22.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "71d3ddb968710759a2c9bf6ff463b1a4f302a083b22b17b17bbefb571b577e60"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.22.1/uah-1.22.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3062707a2635530a93caa9892cbcc93ea98de0c8562fcb084856c62c391c0edf"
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
