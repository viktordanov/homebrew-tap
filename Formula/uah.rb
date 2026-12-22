class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.4/uah-1.24.4-aarch64-apple-darwin.tar.gz"
      sha256 "4d70901a3b1bc7e4fc5e187e90781675c819b1466f96bd0a26d5ccb339aeca71"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.4/uah-1.24.4-x86_64-apple-darwin.tar.gz"
      sha256 "f7076b07265f2893be5f5afdd11b6b734a34a05160d2188869ce3489bb85533a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.4/uah-1.24.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bc31d975f89a756a621c6b2628dd7f938d5ee55b72e94fa80cde9ef208c9f362"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.4/uah-1.24.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab7d2e432b04735d6ec8546d9c0ba216f76a5dc9847ee635d6975abdeb6e272f"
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
