class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.20.2/uah-1.20.2-aarch64-apple-darwin.tar.gz"
      sha256 "c8783ffaeb9944766cb9b2aaea90eed9fbbc3fa735d8f9444da6539d802e5ce6"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.20.2/uah-1.20.2-x86_64-apple-darwin.tar.gz"
      sha256 "b531ac0e61f5595bdf5f10353d6e5a2627bd4db0d62dd8eb634e34c36b3391d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.20.2/uah-1.20.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf6e5e80ede291bb087327a3d3359287a384302b55c055ab5c622600dc93cca1"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.20.2/uah-1.20.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e11110aa3642fd64c4f65fe39a769cf17bf538dcbd2539b8ff79451346767f5"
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
