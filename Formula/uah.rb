class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.22.2/uah-1.22.2-aarch64-apple-darwin.tar.gz"
      sha256 "7214b5ef6ac601536d01441564a7a1bfce4675c113654b83d0b33c9e27c89fd7"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.22.2/uah-1.22.2-x86_64-apple-darwin.tar.gz"
      sha256 "0732be64d1d71cc36b14d04680d90de47fdb445d7f78f450a20a6b84eb3a3d87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.22.2/uah-1.22.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3667906f50716cb6cfcf464d1b3bba0d3a887fc1ec5354456d582ad883548ce4"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.22.2/uah-1.22.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "610cd9595bc118fb4817ee7fea44c2cde21497b0839084d11ffea7427c354bdd"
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
