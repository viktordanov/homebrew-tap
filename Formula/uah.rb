class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.20.1/uah-1.20.1-aarch64-apple-darwin.tar.gz"
      sha256 "4d7696a9ee5889021c4e56d4ad294337c0b9e363a2d33a62785be1afa7fe8cc5"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.20.1/uah-1.20.1-x86_64-apple-darwin.tar.gz"
      sha256 "6dd461499e4146ebb64c8abd79afaa4e806b68019fa2e3ab2687fd774c99877a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.20.1/uah-1.20.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3599bf509f87f73ecb63f0b237d80ea152e155d25957a9ad4087ef13ac254119"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.20.1/uah-1.20.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "428dffa477d419aa48ab79ee6bfd082bece71f9e025eee07da9eedf0e546eb3d"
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
