class Twig < Formula
  desc "Parse, query, edit, and losslessly round-trip Djot, Markdown, HTML, and XML documents"
  homepage "https://github.com/diaryx-org/twig"
  version "7.2.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/diaryx-org/twig/releases/download/v7.2.0/twig-macos-arm64.tar.gz"
      sha256 "d67e05849834036b0f9b89e65317e3756ca75e1252da975b78f382db241e5d55"
    end
    on_intel do
      url "https://github.com/diaryx-org/twig/releases/download/v7.2.0/twig-macos-x86_64.tar.gz"
      sha256 "a7d76fb7a522ae62af994cd728739f6733be8feb51a01bb5a1a3a74c53e3fd30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/diaryx-org/twig/releases/download/v7.2.0/twig-linux-aarch64.tar.gz"
      sha256 "c307dd793dd8671460e9c2137fdbea11926c61ec8568a4696b113e8200023d59"
    end
    on_intel do
      url "https://github.com/diaryx-org/twig/releases/download/v7.2.0/twig-linux-x86_64.tar.gz"
      sha256 "330decd6302af59d8baef2e11fb921e77e877814b17deffcd69a8087d92633a8"
    end
  end

  def install
    bin.install "twig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twig --version")
  end
end
