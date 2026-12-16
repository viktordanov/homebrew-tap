class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.2/uah-1.23.2-aarch64-apple-darwin.tar.gz"
      sha256 "468a0f7c5a03a9fade996f238b7228765eb7711e244bd803fa9fe6d0123c3e70"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.2/uah-1.23.2-x86_64-apple-darwin.tar.gz"
      sha256 "d050e9af988ffce289215fd2396bcd81c72d9f251757da571f25161be106d1a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.2/uah-1.23.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ce55727e58363e07b180bfabe6a9f1580326f99a8b06bde95dcd501c682f6cd9"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.2/uah-1.23.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "204c709367e74be21c43e08dca8e5c39338d58221e795cebb6b564c6a821a58b"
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
