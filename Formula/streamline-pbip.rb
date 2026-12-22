class StreamlinePbip < Formula
  desc "Pure-Rust Power BI PBIP/PBIR/TMDL validator, linter, atomic editor, and MCP server"
  homepage "https://github.com/Streamline-Analytics/streamline-pbip"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-pbip/releases/download/v#{version}/streamline-pbip-macos-arm64.tar.gz"
      sha256 "b3a3a07088c686c935f7ee787acb5c2b216b154adf889de6a9427bdaa8a50c65"
    else
      url "https://github.com/Streamline-Analytics/streamline-pbip/releases/download/v#{version}/streamline-pbip-macos-x64.tar.gz"
      sha256 "595545d06cc57ffe722c1c424b7c2c73828431f20c0664e0f6fd9bccd788476a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-pbip/releases/download/v#{version}/streamline-pbip-linux-arm64.tar.gz"
      sha256 "32e05b9f6b93f3dd49e62b99ebbd41eba5b3c7b1369e9a90ce1c4e7b5d434e55"
    else
      url "https://github.com/Streamline-Analytics/streamline-pbip/releases/download/v#{version}/streamline-pbip-linux-x64.tar.gz"
      sha256 "54dc28c8228fdf6785bbc01196f5e4d70ee6fdac293bf80556cf39eb9c22e537"
    end
  end

  def install
    bin.install "streamline-pbip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamline-pbip --version")
  end
end
