class StreamlinePbip < Formula
  desc "Pure-Rust Power BI PBIP/PBIR/TMDL validator, linter, atomic editor, and MCP server"
  homepage "https://github.com/Streamline-Analytics/streamline-pbip"
  version "0.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-pbip/releases/download/v#{version}/streamline-pbip-macos-arm64.tar.gz"
      sha256 "7acf936db317fe991be430132019e184b7d8a2d5796bfe02f286f728827419b2"
    else
      url "https://github.com/Streamline-Analytics/streamline-pbip/releases/download/v#{version}/streamline-pbip-macos-x64.tar.gz"
      sha256 "d224b7ec0f457a456760a2ba172259efeccd8c37dc5829ce00843941a1432a31"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Streamline-Analytics/streamline-pbip/releases/download/v#{version}/streamline-pbip-linux-arm64.tar.gz"
      sha256 "2644f3fdd39161a4bbc22c6d55e1ad8a959232cc9efb53af4859b716eaf8dbf6"
    else
      url "https://github.com/Streamline-Analytics/streamline-pbip/releases/download/v#{version}/streamline-pbip-linux-x64.tar.gz"
      sha256 "7250d9d77d7ab80d0990dfdfb81f28cda7701d8447741b420005f060ef056ead"
    end
  end

  def install
    bin.install "streamline-pbip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/streamline-pbip --version")
  end
end
