class Streamline < Formula
  desc "Pure-Rust 12-engine SQL CLI & MCP Server for Streamline Studio"
  homepage "https://www.streamlineanalytics.ai/streamline-studio"
  version "0.6.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-arm64.tar.gz"
      sha256 "13bd7ccd6b2248c1f83e1960c32eb9906609fc6818c05709081fe809820de037"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-x64.tar.gz"
      sha256 "f92da41ea1361a62f545ca493b83b6c5cd2764015859958adff66268e36f1ccb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-arm64.tar.gz"
      sha256 "be50bbced66e22008bd0c4f4f64d20ae15979a9509159b74055863b0991e6ce3"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-x64.tar.gz"
      sha256 "3e65d37a1f93b0d9b5b2477b118d755722953527de90cb7d5efe2e861d5c9487"
    end
  end

  def install
    bin.install "streamline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamline --version")
  end
end
