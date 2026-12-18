class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.3/uah-1.24.3-aarch64-apple-darwin.tar.gz"
      sha256 "98ceeeeaefdf35084870592835b8a2e073c901be3826708679a8fa40d19af29e"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.3/uah-1.24.3-x86_64-apple-darwin.tar.gz"
      sha256 "2afc7ffdf2ccf304ec9bb88b7eea6beb0946e2790a87388145ba5d486ccdc412"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.3/uah-1.24.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7571f56033c5aa16e916f58676befee9e26e7b9ed0667e23102bee1c729fe65d"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.3/uah-1.24.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44eb17d30905f456386e67acfaf8f62138430fa005abfd9742685caa8919ec13"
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
