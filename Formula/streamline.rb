class Streamline < Formula
  desc "Pure-Rust 13-engine SQL & DAX Studio CLI & MCP Server for Streamline Studio"
  homepage "https://www.streamlineanalytics.ai/streamline-studio"
  version "1.0.1"
  license "MS-PL"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-arm64.tar.gz"
      sha256 "a9ce191c78a1601e1d2f69262b8a24e6ad5efd30442d5db3a513d66594013e0d"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-x64.tar.gz"
      sha256 "6f93802552d468f97a375184751e8c3d649c28b9ff085e88fdf2329e5839508a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-arm64.tar.gz"
      sha256 "0a373c6566f71d151fa5bb4a20dd8962c5552a3e455b7e9fd5d64d85308fd9e5"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-x64.tar.gz"
      sha256 "e5c820b761f961716b346a2c97814349ab7f292c2dc42964d13d20c7a3b5e317"
    end
  end

  def install
    bin.install "streamline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamline --version")
  end
end
