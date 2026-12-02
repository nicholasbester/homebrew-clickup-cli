class ClickupCli < Formula
  desc "CLI for the ClickUp API, optimized for AI agents"
  homepage "https://github.com/nicholasbester/clickup-cli"
  version "0.20.0"
  license "BUSL-1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.20.0/clickup-macos-arm64.tar.gz"
      sha256 "ef3828aec7e54da7e0e73206ed3f0a0acb56fff4d95fa422ce5e421f3d2ef105"
    else
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.20.0/clickup-macos-x86_64.tar.gz"
      sha256 "3fa44025390166fc651ccfaf0a33136250ff7d1d5e7149ca4abc04d5e86d199e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.20.0/clickup-linux-arm64.tar.gz"
      sha256 "bfe0f3ce0d32c0624595275667d873b67f92342ed6ff653c19d54d4024c287d1"
    else
      url "https://github.com/nicholasbester/clickup-cli/releases/download/v0.20.0/clickup-linux-x86_64.tar.gz"
      sha256 "8609485eeca22d9a53e82f11f5e8743e6497242252fb3cf996b69a86dba28e0b"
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
