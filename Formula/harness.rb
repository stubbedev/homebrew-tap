class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.6"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.6/harness_darwin_arm64"
      sha256 "f4cc223021083ad178e16fedf648893275629bdd04f8d6bc77f58c9f58389683"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.6/harness_linux_amd64"
      sha256 "02625b666ed78ef35bc4adc9b7ec636ee809f97a77b8e01cd629dce82f6cf9c1"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.6/harness_linux_arm64"
      sha256 "e617195d270f05c7060ab8a115cf3f62ae3c1a4f8314f95d8e0fd8503ecdb9d3"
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
