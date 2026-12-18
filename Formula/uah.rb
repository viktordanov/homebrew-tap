class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.2/uah-1.24.2-aarch64-apple-darwin.tar.gz"
      sha256 "537fda14a3667a087e5aad27ac4a73d42be34d388625a25ad09353e59a8682bd"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.2/uah-1.24.2-x86_64-apple-darwin.tar.gz"
      sha256 "3de8bca78d88d3b18871de6ecdf8e7a5e1a8757b037eea18c22cbd1e90bce8f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.2/uah-1.24.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "97aead927f299b5a8dda860f1780840918383c1bbb39b0e57956990baab06677"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.2/uah-1.24.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "632e84db8414c6d2a582fdd7ab42d6554eca7e71bd487aca0ac73a64a7466021"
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
