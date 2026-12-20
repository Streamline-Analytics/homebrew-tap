class Streamline < Formula
  desc "Pure-Rust 13-engine SQL & DAX Studio CLI & MCP Server for Streamline Studio"
  homepage "https://www.streamlineanalytics.ai/streamline-studio"
  version "1.0.0"
  license "MS-PL"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-arm64.tar.gz"
      sha256 "ca1422ebf2e9048e3bcba6c2e0163b6cb4825f4acd0c468d3dff4f7ccfa4da54"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-x64.tar.gz"
      sha256 "0d1c88aa0f4960bd2fddd3a6b5c741126a2add9033d1d472718c9042497691f5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-arm64.tar.gz"
      sha256 "353950da64c49d7f1e206dfc6bbbfd955a71e6da59f9fb016bcbd2561a904713"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-x64.tar.gz"
      sha256 "3046fb096ecd38ec8b049f356044bfc5bf2fabf8758058d1dad2803016bc2be8"
    end
  end

  def install
    bin.install "streamline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamline --version")
  end
end
