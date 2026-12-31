class Fig < Formula
  desc "Parse, edit, and convert config files while preserving comments. Supports JSON, YAML, TOML, and more."
  homepage "https://github.com/diaryx-org/fig"
  version "7.1.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/diaryx-org/fig/releases/download/v7.1.0/fig-macos-arm64.tar.gz"
      sha256 "b9253deafc4137265b6076eddfd0566ec3b7d79f56d35559c330aa356b65c6aa"
    end
    on_intel do
      url "https://github.com/diaryx-org/fig/releases/download/v7.1.0/fig-macos-x86_64.tar.gz"
      sha256 "75f3adfcae4d0198babe74714a60d80736fde39fd51af8aed57f4445153f96ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/diaryx-org/fig/releases/download/v7.1.0/fig-linux-aarch64.tar.gz"
      sha256 "f381e52c6dda757176df3feb8fc1576650b6ff40649e4dfc270d3f54cb93e37e"
    end
    on_intel do
      url "https://github.com/diaryx-org/fig/releases/download/v7.1.0/fig-linux-x86_64.tar.gz"
      sha256 "8874c0ae0efd392506a3e09c204c30d284d954f1d65078e01c537bc7c5a9ec66"
    end
  end

  def install
    bin.install "fig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fig --version")
  end
end
