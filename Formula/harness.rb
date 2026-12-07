class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.3"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.3/harness_darwin_arm64"
      sha256 "23d25a1dd5b51a5b582a24d39cab2faa2197244b7423ad5f90f079de5f67b569"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.3/harness_linux_amd64"
      sha256 "cfd347cfe0cbdf4afd86a89a65cbc38502ee8d87a33e9a4211683ee314949acd"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.3/harness_linux_arm64"
      sha256 "baf43204ef84163eaf1e3145a76f136a5585ed19cd2f3918937013c804853300"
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
