class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.19.0/uah-1.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "04c459d261851caa26bacca7602d67ee922d63f971d947acc73a69bccb17a7f6"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.19.0/uah-1.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "ca6246d289ea400ecb2ce0c016d45b0998917a0196581727915a778017856e38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.19.0/uah-1.19.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3fee38fe9c739730e887acfee1050af069f9de6d1f68d534870e38031584b810"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.19.0/uah-1.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3f7bb45bf9deadb0917c968aecd5d6c7f09efb4f644c8dea2bd6863438d86c9"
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
