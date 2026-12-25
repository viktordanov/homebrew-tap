class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.7/uah-1.24.7-aarch64-apple-darwin.tar.gz"
      sha256 "6aa9e857d07d74ea63392f7249ca3d07d0d18f92001a3caf8f96d9930fb11b9b"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.7/uah-1.24.7-x86_64-apple-darwin.tar.gz"
      sha256 "73f28c6747152acfc497ac418a552e95757d002c113a3c27f12caa5baf9838ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.7/uah-1.24.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5b54b5c868ad0a7db50674d2c9ed0df9de88f12ed225ca2dd4614af772a5458"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.24.7/uah-1.24.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "517267cc3b8d1be7267e1cb1d3dadce366da9a4b74ed1ab5a60b780cd8b805ea"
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
