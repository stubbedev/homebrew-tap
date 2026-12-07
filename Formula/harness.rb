class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.0"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.0/harness_darwin_arm64"
      sha256 "91186d4abdf65c21a352fb153b9b03f9de5fced3c508ea090bc87b1dffb53b6e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.0/harness_linux_amd64"
      sha256 "140a19bc5b5124dab42f4e65c16224248223cd3b847285657ad5b7d66ccf1667"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.0/harness_linux_arm64"
      sha256 "d28fb187566d37f15549bb56fdc8580713afd80d6c5e3eabd100e7c9a6f3e1fe"
    end
  end

  def install
    bin.install asset => "harness"
    chmod 0555, bin/"harness"
  end

  def test
    assert_match version.to_s, shell_output("#{bin}/harness --version")
  end

  def asset
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.intel? ? "amd64" : "arm64"
    "harness_#{os}_#{arch}"
  end
end
