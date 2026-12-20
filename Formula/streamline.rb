class Streamline < Formula
  desc "Pure-Rust 13-engine SQL & DAX Studio CLI & MCP Server for Streamline Studio"
  homepage "https://www.streamlineanalytics.ai/streamline-studio"
  version "0.8.0"
  license "MS-PL"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-arm64.tar.gz"
      sha256 "476a6a78ad50a469749a10cf096fa5dbc10f88cc208d541f61d353f03fe2af75"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-x64.tar.gz"
      sha256 "1bf69a0fdfaf02b2f6d6f0860be0b18483ca0e4870cea94fd67414c4a09a0d45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-arm64.tar.gz"
      sha256 "dd3fed0d6ee9bd24c3833cc4ee32f5fd3393dca9f9fdf8f554f7a9f508191a2a"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-x64.tar.gz"
      sha256 "8866b67ebf76e7a9b6a460a7a4587e85042432a8a3d60b1823f38c1439eae6e5"
    end
  end

  def install
    bin.install "streamline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamline --version")
  end
end
