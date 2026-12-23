class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.6/uah-1.24.6-aarch64-apple-darwin.tar.gz"
      sha256 "c764df70cc51358cd532d65c3669f84be19a43a0fcdd73b737c811bcf0d15fd0"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.6/uah-1.24.6-x86_64-apple-darwin.tar.gz"
      sha256 "be39233cb3df90f49e19cb3ccc2746a859310c351afea363b9eb3881fa6e9a7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.6/uah-1.24.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a8a092c46fc574169c75098bfd580f1602f406959e9647a738c2ed2d99558d9e"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.6/uah-1.24.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3fa4a04394fd3eaef7f90ddea6b3e99d3730d75b7c2c5a7522e6205c487d7a0"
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
