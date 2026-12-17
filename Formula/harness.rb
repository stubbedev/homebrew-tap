class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.11"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.11/harness_darwin_arm64"
      sha256 "0aa39b8eece13161b8467db6c1512561ce1a90b5596cad59425c12480a1d1e0a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.11/harness_linux_amd64"
      sha256 "fa42e64e1405f71544422f1399f1e06f7fa1a119d1c8b3ad2a898af248745215"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.11/harness_linux_arm64"
      sha256 "1b910541a965b47944c97a5958bd9795f3c36ee3f00069bfcbbb898871a5706c"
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
