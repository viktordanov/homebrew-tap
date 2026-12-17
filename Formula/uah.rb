class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.0/uah-1.24.0-aarch64-apple-darwin.tar.gz"
      sha256 "ac19fb4832bb751ad84b44aa36c38b69172b8f531b399edb9c883f19105c04a0"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.0/uah-1.24.0-x86_64-apple-darwin.tar.gz"
      sha256 "eae80ad61d435a89d22425a3cb54a493f36193551e791841bdae9ce989ac5839"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.0/uah-1.24.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e09a30e9765978cf43cb39c7812a07df5977cbd7d5473c380e06cad085abbb37"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.0/uah-1.24.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d614eb412378f253de1f211ec2eb2dd58e5fde3d5d8a1f7ff64b6a2fb47b5f0a"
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
