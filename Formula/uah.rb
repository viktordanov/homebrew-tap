class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.1/uah-1.23.1-aarch64-apple-darwin.tar.gz"
      sha256 "29829fb51263e6b6fdb6e7a405d9acd528d4e110095df18d00db0a29375e155f"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.1/uah-1.23.1-x86_64-apple-darwin.tar.gz"
      sha256 "d465956ff8711f68e58e4b57efcce7bb57ae8d95630f0f4a8dcd9107c93bcb90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.1/uah-1.23.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c16987a1d9ce68876b0ddeeb4751b51185087e19e4fbd3b60c4d843cf3f15893"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.1/uah-1.23.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "177c34bc1586bf3d43c2f7de99f0cb5093382e5cbe615c8d96644bdbc6a26e1b"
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
