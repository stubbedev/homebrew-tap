class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.7"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.7/harness_darwin_arm64"
      sha256 "3b8fb4d613cac529b49e7cb6965a2acfdda44d6707032d2d2e6ae8936b02f22b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.7/harness_linux_amd64"
      sha256 "8562f050faa8284c1b08add7971b9cb808cdefb2d681cb85265c95918dbb48f9"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.7/harness_linux_arm64"
      sha256 "96e333b0c31bb851b240f1b762c2c6baf4d82cd75b489d01d640a68e86466cdf"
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
