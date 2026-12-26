class Streamline < Formula
  desc "Pure-Rust 13-engine SQL & DAX Studio CLI & MCP Server for Streamline Studio"
  homepage "https://www.streamlineanalytics.ai/streamline-studio"
  version "1.2.0"
  license "MS-PL"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-arm64.tar.gz"
      sha256 "f6f97dc83c6c4572e1884b05db68094c5b7b68be736cd273e8c1c9538a176d61"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-x64.tar.gz"
      sha256 "37edb480cff07710bf94105c2f8e9a451538f59e8a0845e5560a7ddc549dc345"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-arm64.tar.gz"
      sha256 "354777dfca850dd6839bcd4229cb6c7a2dd3905e06a533a376583435fb24afe8"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-x64.tar.gz"
      sha256 "16c12f198f75ef53cada3a232f21a8798c592b44214dfd481adc0fb585cee611"
    end
  end

  def install
    bin.install "streamline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamline --version")
  end
end
