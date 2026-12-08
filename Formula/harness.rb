class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.5"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.5/harness_darwin_arm64"
      sha256 "4471ab69e4490349e8a44ce0d3a0794a5a4011abd2d264b19ac7e06648206102"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.5/harness_linux_amd64"
      sha256 "d8b59a28a93a4fff2cf9b85ccdea6a18c99ae4ef0192354c4939107441f22c10"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.5/harness_linux_arm64"
      sha256 "df4d5846da4f36344145645783d92b27be33e6f022568636134c93e14c26b499"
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
