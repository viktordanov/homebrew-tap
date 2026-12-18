class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.1/uah-1.24.1-aarch64-apple-darwin.tar.gz"
      sha256 "b6ef07386592d5e40f9b1a74d1bd572da1b6ee405dd6994453f6a6bffe4511e4"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.1/uah-1.24.1-x86_64-apple-darwin.tar.gz"
      sha256 "634e994510fcb7a39630f94750cbca206687a471a9a05583f01dcd5740a9134f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.1/uah-1.24.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9d1f53ee7feb4282c366206c0bcf2fce1098a8373e7b733fe76b917c0af24d26"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.1/uah-1.24.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "46d374d23a7d3607dc2c5ca816c954f5240d7eb67670d4666be2b0e4b73817c1"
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
