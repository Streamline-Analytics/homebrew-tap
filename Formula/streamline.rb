class Streamline < Formula
  desc "Pure-Rust 12-engine SQL CLI and MCP Server for Streamline Studio"
  homepage "https://www.streamlineanalytics.ai/streamline-studio"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-arm64.tar.gz"
      sha256 "d533b32f354ca44a9b911049a084de9c3c4d79aa959c483787e7f70b517aa260"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-x64.tar.gz"
      sha256 "a4efb3fb05ed843f3965b5dd1d70964bdb989372b01d9758ba0e3ce46b97501e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-arm64.tar.gz"
      sha256 "06dc344ceaa50167a997ce02bcbf5aa99775582572d1e220ed4795a1e14b745e"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-x64.tar.gz"
      sha256 "d0788e05676ced68b90716bd5066e96ab119438b8d2cb905718a8fa33b5df044"
    end
  end

  def install
    bin.install "streamline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamline --version")
  end
end
