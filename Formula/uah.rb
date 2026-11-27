class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.18.0/uah-1.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "f035954fe2976a01910152aca3a385c772a2428d07f18467d44e9f5ddd668e22"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.18.0/uah-1.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "3778a95ce2f4c8d2dd6bf696a4e3a269145c26f5c49004f0520d6b2f24950ff9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.18.0/uah-1.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e9b6d394745b97edbcf65bea820717b8153ef356359ca5d8e8c9ebff0496221f"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.18.0/uah-1.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c16481127fb5da92d292534cd413ea745fbed6cd1b117d37682a8f0888c738e"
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
