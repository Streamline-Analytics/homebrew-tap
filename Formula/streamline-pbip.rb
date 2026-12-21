class StreamlinePbip < Formula
  desc "Pure-Rust Power BI PBIP/PBIR/TMDL validator, linter, atomic editor, and MCP server"
  homepage "https://github.com/Streamline-Analytics/streamline-pbip"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-pbip/releases/download/v#{version}/streamline-pbip-macos-arm64.tar.gz"
      sha256 "955737a8f7b2eea9c1f6ad721472f8643d6fa7d17fa39509dccb1e5afc71d75c"
    else
      url "https://github.com/Streamline-Analytics/streamline-pbip/releases/download/v#{version}/streamline-pbip-macos-x64.tar.gz"
      sha256 "af54439840b8559418d680046fd12011b1cdd1bc59af4a9d6b7cce21b578c480"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-pbip/releases/download/v#{version}/streamline-pbip-linux-arm64.tar.gz"
      sha256 "a7909e5efbd088bcb02c43792bb7e45e4643e567edbe1f73f4f023fd164cf0d0"
    else
      url "https://github.com/Streamline-Analytics/streamline-pbip/releases/download/v#{version}/streamline-pbip-linux-x64.tar.gz"
      sha256 "64221b1329b2e18a88c37f1fb4a900dd52de332a3d6f184fc44ded9b51f96f12"
    end
  end

  def install
    bin.install "streamline-pbip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamline-pbip --version")
  end
end
