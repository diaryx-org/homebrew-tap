class Twig < Formula
  desc "Parse, query, edit, and losslessly round-trip Djot, Markdown, HTML, and XML documents"
  homepage "https://github.com/diaryx-org/twig"
  version "7.1.1"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/diaryx-org/twig/releases/download/v7.1.1/twig-macos-arm64.tar.gz"
      sha256 "dcaf3d00a876827fdf4351197ff0dd602241a14825cd894a5293e9c8585c99ad"
    end
    on_intel do
      url "https://github.com/diaryx-org/twig/releases/download/v7.1.1/twig-macos-x86_64.tar.gz"
      sha256 "18adb5877bc1944c24f9a1c9c8260aba29b7ec8568fe52038f07fd3b8718aaa6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/diaryx-org/twig/releases/download/v7.1.1/twig-linux-aarch64.tar.gz"
      sha256 "a41f7e589db86562db0ccd2676d7bd900704691f9b359b8a99134e80061caab4"
    end
    on_intel do
      url "https://github.com/diaryx-org/twig/releases/download/v7.1.1/twig-linux-x86_64.tar.gz"
      sha256 "951cbf279b33cf80903301d5d3ef971a7b4b9587e6a4eec521b34b103218c24f"
    end
  end

  def install
    bin.install "twig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twig --version")
  end
end
