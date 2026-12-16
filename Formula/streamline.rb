class Streamline < Formula
  desc "Pure-Rust 12-engine SQL CLI & MCP Server for Streamline Studio"
  homepage "https://www.streamlineanalytics.ai/streamline-studio"
  version "0.6.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-arm64.tar.gz"
      sha256 "aa770c18976c4d2d62478d6f44a237ae431c0839ad4e9c02850ca062a4e71595"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-macos-x64.tar.gz"
      sha256 "165a08504c9dca62359e4f1728e82c500cfcb47b06b55b83630354cda7604545"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-arm64.tar.gz"
      sha256 "2f68c4b75e0562d2a661f8dd5376db2455a1d0fefe02a4cb3e5f093128a2dc30"
    else
      url "https://github.com/Streamline-Analytics/streamline-studio/releases/download/v#{version}/streamline-cli-linux-x64.tar.gz"
      sha256 "d1645ba7e54eb7b7646c11c72a479b8f5fa93572acc81ac229724fec442509fd"
    end
  end

  def install
    bin.install "streamline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamline --version")
  end
end
