class ClickupCli < Formula
  desc "CLI for the ClickUp API, optimized for AI agents"
  homepage "https://github.com/nicholasbester/clickup-cli"
  version "0.19.0"
  license "BUSL-1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.19.0/clickup-macos-arm64.tar.gz"
      sha256 "656ff9c9cf66b1d42205af3ebb39627aa1e0ef05af6967d65cd90f93f9300369"
    else
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.19.0/clickup-macos-x86_64.tar.gz"
      sha256 "77da0bec471c09c56368cfab9ff00f0f6a7d1977d7b549d4dc7fe1bd5d50eed5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.19.0/clickup-linux-arm64.tar.gz"
      sha256 "a338bc7b20a1c242a3fd7cd04967398f1bfa0f436418b14767147924be5af929"
    else
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.19.0/clickup-linux-x86_64.tar.gz"
      sha256 "f47f71b364dd57765f062014af3ed1d0b1bccdc746b2daba9a882bb6432c8e50"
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
