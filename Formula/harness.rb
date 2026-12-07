class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.1"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.1/harness_darwin_arm64"
      sha256 "6b5bdba0ccead2e40ebd90be65145d50fdfd981d354f5e374032f4358bb31e26"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.1/harness_linux_amd64"
      sha256 "3ef0600716eefa9f08c9675c1356b8d7e60a253e706d0bb530dc4d2e4f5d3f9d"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.1/harness_linux_arm64"
      sha256 "65a53c27316c7d4093e67e0988f56925e0da11287cc0984d4d87091a90b2ebe0"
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
