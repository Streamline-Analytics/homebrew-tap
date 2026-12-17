class Streamline < Formula
  desc "Pure-Rust 12-engine SQL CLI & MCP Server for Streamline Studio"
  homepage "https://www.streamlineanalytics.ai/streamline-studio"
  version "0.6.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-arm64.tar.gz"
      sha256 "1f70f7c2c7cd526191275f707018eb792b547e39a3df76e460c985392faa0f53"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-x64.tar.gz"
      sha256 "7097bbfd0d2744010eb6e9efc4e8b7a294f95b1bd0448130981a4caaa4516ba6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-arm64.tar.gz"
      sha256 "2c58acc3b7ddab6e978e761c1f89a70e3b150567c20e107ab982ebf043ab0cf1"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-x64.tar.gz"
      sha256 "68f2cdedcede31c8dcfc61c1ebd3906ec8b8a17375372049795dd2bb56dbcb74"
    end
  end

  def install
    bin.install "streamline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamline --version")
  end
end
