class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.18.1/uah-1.18.1-aarch64-apple-darwin.tar.gz"
      sha256 "ac5b27ff692a2327b5e89abcbdcc6d3af107037e7f89a338976aee2229e0268a"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.18.1/uah-1.18.1-x86_64-apple-darwin.tar.gz"
      sha256 "bab0549685ef9e1e390365ccec1223e1642f6392cda3f6b3fb82a9e7487fa6e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.18.1/uah-1.18.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "577b0ca8f8d3680a8003c0d7ddf496a904c50d8d751ea123eca0239c97966924"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.18.1/uah-1.18.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d02cbeea9c070ec214bb8486d8bf386d8110725c7368c169083bc62c1405cdf1"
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
