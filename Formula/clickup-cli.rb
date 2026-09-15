class ClickupCli < Formula
  desc "CLI for the ClickUp API, optimized for AI agents"
  homepage "https://github.com/nicholasbester/clickup-cli"
  version "0.18.0"
  license "BUSL-1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.18.0/clickup-macos-arm64.tar.gz"
      sha256 "94c7d63d330c678c22afb0f389d53e972a6384a087b702dda1138c6b0720cecd"
    else
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.18.0/clickup-macos-x86_64.tar.gz"
      sha256 "ff9f5b6c9d2b6392eabcb6496ec608ad68e8cc7ca60e604475dd789d968c392b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.18.0/clickup-linux-arm64.tar.gz"
      sha256 "bc0e7482e9b9f6fc7c04bc04f7bf0797cc7fdd140097818c8068fe528b21ac6c"
    else
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.18.0/clickup-linux-x86_64.tar.gz"
      sha256 "f88cc1373a5ca1ed0a204300f6eff84f5275e9f35aa50b0e6a08b77046f35cb6"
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
