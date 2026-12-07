class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "0.0.101"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v0.0.101/harness_darwin_arm64"
      sha256 "4e648d86d0f94a49eeecb753d0f6fdab8a320334311ac66a4e60ab59db6221a7"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v0.0.101/harness_linux_amd64"
      sha256 "9016c49b137a8a38913c93760d84bb3c94ff868206dc180a1acb44fc6dd02324"
    else
      url "https://github.com/stubbedev/harness/releases/download/v0.0.101/harness_linux_arm64"
      sha256 "2e80ef80381d163440651fb9e1c67a516fbe738bda9b2463da3d2dfc66a217da"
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
