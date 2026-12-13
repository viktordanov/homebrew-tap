class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.22.0/uah-1.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "0fdfc983d24a069c600e0889ebca03971f509205af463bf41f522597e0a471bd"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.22.0/uah-1.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "83eb55eec21924778b6f291d334487bdf0eca24951b55eef02c7816c3916cd98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.22.0/uah-1.22.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f518895398e0a2f0ed18d7288ee2c36fa4ee362bb63205d7a8d85c0ae837f63f"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.22.0/uah-1.22.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5fd42ddbde5998a8891842d5924ac1e816aaecabb4a84bdbf8d097f8f52a2bed"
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
