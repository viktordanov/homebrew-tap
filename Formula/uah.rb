class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.5/uah-1.24.5-aarch64-apple-darwin.tar.gz"
      sha256 "6ec06ada3d7cc2e0a330a4c171af50666216b4d3bbce001f82df90adc63e1572"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.5/uah-1.24.5-x86_64-apple-darwin.tar.gz"
      sha256 "d550374f20c502377f86a588dc93e652ae95730ceef2dbff94fa4e49cba88bdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.5/uah-1.24.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e66f0199ae0b7003d83d0d0fb8985fe564e78458af3b9146b305f0612ae9714f"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.5/uah-1.24.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "58f3c2462a888cc8f625562ef0b509653f567d86f43c16b87f480efaaf9046d6"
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
