class Streamline < Formula
  desc "Pure-Rust 13-engine SQL & DAX Studio CLI & MCP Server for Streamline Studio"
  homepage "https://www.streamlineanalytics.ai/streamline-studio"
  version "0.6.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-arm64.tar.gz"
      sha256 "a218f2c26011e990cfd4ae16d9960858770fae99ff0b1a674cef3c64d9a3dcd8"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-x64.tar.gz"
      sha256 "c31a8446f54291930d7896d1ac6fae8a7c8fbcb44478a3cd4461d5becb3305b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-arm64.tar.gz"
      sha256 "2f4fd8be294a40e8b2e49dc19a187aba59281b9620a388662995ca07f41a1f6c"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-x64.tar.gz"
      sha256 "4f81683b9cb2974de62ff0595ea4b298834ca64c5aa1ae86b4e0642809b6d350"
    end
  end

  def install
    bin.install "streamline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamline --version")
  end
end
