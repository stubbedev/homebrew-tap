class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "0.0.98"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v0.0.98/harness_darwin_arm64"
      sha256 "27aef3a6a1b60bc2b990d997d9b2dfb2bb8313cc1f4a02d769b65fb4378f5bf9"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v0.0.98/harness_linux_amd64"
      sha256 "ae60a1cfb710189b4deb22518705ea90d04d0e44ef2549d10520d85250faf6de"
    else
      url "https://github.com/stubbedev/harness/releases/download/v0.0.98/harness_linux_arm64"
      sha256 "70c50b179c7d142ae513a70b279c2d3f1a1b40c0f3cb0142c31fefd89b94d572"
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
