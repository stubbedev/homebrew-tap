class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "0.0.95"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v0.0.95/harness_darwin_arm64"
      sha256 "ec28dd5748b01f26f0f4523f513dba584cc64a862c9e5da548bf4b283491163f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v0.0.95/harness_linux_amd64"
      sha256 "c9b50fff9dbf79194b37506837cbfe979ac4bce6d0710bde3d05251c157d046f"
    else
      url "https://github.com/stubbedev/harness/releases/download/v0.0.95/harness_linux_arm64"
      sha256 "f7a00cb3b2f94c33f5c1ae1dc6c82b017abe5ce3cf120b98ced90024a61222ae"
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
