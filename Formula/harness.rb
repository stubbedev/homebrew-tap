class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.4"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.4/harness_darwin_arm64"
      sha256 "6d2cd276c02c537545eb3522a580b78a7c2826be7e50080117ae34693d3641c6"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.4/harness_linux_amd64"
      sha256 "af4a311cde7debe3f3bdbf5de8e26cb5473220d44c7c76b64378643a2e0ff579"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.4/harness_linux_arm64"
      sha256 "420509739a53c6ac87eca1419e7b6fb42d714fed6bd3023a7240c8a9fc4706da"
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
