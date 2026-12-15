class Uah < Formula
  desc "Terminal coding agent that works like Codex, built on unreal-agent"
  homepage "https://github.com/viktordanov/uah"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.0/uah-1.23.0-aarch64-apple-darwin.tar.gz"
      sha256 "5fd7ca0aa78b4a16e96b9d281ed47fb038d0123674b293294aca2e78afc7fdc0"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.0/uah-1.23.0-x86_64-apple-darwin.tar.gz"
      sha256 "ee72cd388728c0bc7d5eda88719f2167a2da610e402229e459ddbde2cc412d75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.0/uah-1.23.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c6302c0b7ddd19bbe05376c18415db3dbac62b7fe179db7c0c6ba51001b3dd76"
    end
    on_intel do
      url "https://github.com/viktordanov/uah/releases/download/v1.23.0/uah-1.23.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "443f7a8b1b7d01419d8af930361a4c1452b155a05f8f4def097434ebcffada3f"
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
