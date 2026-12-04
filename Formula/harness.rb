class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "0.0.96"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v0.0.96/harness_darwin_arm64"
      sha256 "2b2d2b8875420545514d63026d709142288cb456da4b8ab7433b95470d315c4c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v0.0.96/harness_linux_amd64"
      sha256 "1dfb639204ce0083d202cdb160717f53e18a0cb5733f52adaa2acc5b8ce06e8b"
    else
      url "https://github.com/stubbedev/harness/releases/download/v0.0.96/harness_linux_arm64"
      sha256 "d6332973a6d8ebd1d7f15f00d8d0964b299d46fbc591345a267226b1b6f48728"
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
