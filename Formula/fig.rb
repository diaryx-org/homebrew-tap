class Fig < Formula
  desc "Parse, edit, and convert config files while preserving comments. Supports JSON, YAML, TOML, and more."
  homepage "https://github.com/diaryx-org/fig"
  version "7.0.1"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/diaryx-org/fig/releases/download/v7.0.1/fig-macos-arm64.tar.gz"
      sha256 "51d6a5d56d5c54f059b209531d95306fec87b96a90f4020c007845c39bf2a46a"
    end
    on_intel do
      url "https://github.com/diaryx-org/fig/releases/download/v7.0.1/fig-macos-x86_64.tar.gz"
      sha256 "167297054d2cb8e8b90b371ceb2216ebcc812234e91b3994d885d42bb0b264c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/diaryx-org/fig/releases/download/v7.0.1/fig-linux-aarch64.tar.gz"
      sha256 "e35626a812d0f23c7947678e967b65ee68ea60ad72521ab9e2a3183141cb3375"
    end
    on_intel do
      url "https://github.com/diaryx-org/fig/releases/download/v7.0.1/fig-linux-x86_64.tar.gz"
      sha256 "26616472fe111d595314f6c87d03ab75293d5a7949fdfc007225b9b951fb8886"
    end
  end

  def install
    bin.install "fig"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fig --version")
  end
end
