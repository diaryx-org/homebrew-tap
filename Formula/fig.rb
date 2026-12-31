class Fig < Formula
  desc "Parse, edit, and convert config files while preserving comments. Supports JSON, YAML, TOML, and more."
  homepage "https://github.com/diaryx-org/fig"
  version "7.1.1"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/diaryx-org/fig/releases/download/v7.1.1/fig-macos-arm64.tar.gz"
      sha256 "52de4d0242756a589878c96f0e02bd0b3575e3a63206cac3c4ebb515cab1f91f"
    end
    on_intel do
      url "https://github.com/diaryx-org/fig/releases/download/v7.1.1/fig-macos-x86_64.tar.gz"
      sha256 "d5e8739116c7cdd51ed49f16f48584a2f0bd99ddfd0f0436f84dd08511bef1fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/diaryx-org/fig/releases/download/v7.1.1/fig-linux-aarch64.tar.gz"
      sha256 "dc3941cd0b94bc688d219fce242b8f27bd6ee6a69574c21d30a217fbf885b56e"
    end
    on_intel do
      url "https://github.com/diaryx-org/fig/releases/download/v7.1.1/fig-linux-x86_64.tar.gz"
      sha256 "2a4d7fa3b47a0717963d010739bacb2afa5f42242c9c3235facb815c839c6f31"
    end
  end

  def install
    bin.install "fig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fig --version")
  end
end
