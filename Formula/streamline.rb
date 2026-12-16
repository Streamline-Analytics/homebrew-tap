class Streamline < Formula
  desc "Pure-Rust 12-engine SQL CLI and MCP Server for Streamline Studio"
  homepage "https://www.streamlineanalytics.ai/streamline-studio"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-arm64.tar.gz"
      sha256 "b733fcec9d6d652750304c49b0f2cf64faaf6fd3389c906f92fdf95df5e18470"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-x64.tar.gz"
      sha256 "6cfd8d8a5aabf751d610030afc8e2880259c569c215c6247803eac19ac8d0861"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-arm64.tar.gz"
      sha256 "87827b83bd97b7de8a61786745e7f60fe7b1786370c7c3f39f2a958a0484d3c6"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-x64.tar.gz"
      sha256 "97af91734f6252dd380c2ed0b07dbbdbc86f160d37a59d14a499df8471d25bce"
    end
  end

  def install
    bin.install "streamline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamline --version")
  end
end
