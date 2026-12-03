class ClickupCli < Formula
  desc "CLI for the ClickUp API, optimized for AI agents"
  homepage "https://github.com/nicholasbester/clickup-cli"
  version "0.21.0"
  license "BUSL-1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.21.0/clickup-macos-arm64.tar.gz"
      sha256 "38d23dcfecffa0679b80c55ebf35e4961a98a324345dee6932cb2fa1429f5dd5"
    else
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.21.0/clickup-macos-x86_64.tar.gz"
      sha256 "2166f2cf437721159ed6dc7d5c8443a1e178444caaa346d939cb7105b600f8ad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.21.0/clickup-linux-arm64.tar.gz"
      sha256 "e2134f5a459eb4c18d910a5b796377245811d74a6c0a7ee7cbf5872e6ef397c3"
    else
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.21.0/clickup-linux-x86_64.tar.gz"
      sha256 "3e8253041dffa9ad2b8fc26779230b52f417b9a98aa12e152572f6b2c529876c"
    end
  end

  def install
    bin.install "clickup-cli", "clkup"
    generate_completions_from_executable(bin/"clickup-cli", "completions")
  end

  test do
    assert_match "clickup-cli #{version}", shell_output("#{bin}/clickup-cli --version")
    assert_match "clickup-cli #{version}", shell_output("#{bin}/clkup --version")
  end
end
