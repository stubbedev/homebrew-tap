class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.12"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.12/harness_darwin_arm64"
      sha256 "c4e605bab3b85939102bfe0b76827e706b2ae01dae47c314c88722b671ac97af"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.12/harness_linux_amd64"
      sha256 "ae0542f969331942091b2272c3506441f35903a0d818fa8396ffa87d68dbc153"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.12/harness_linux_arm64"
      sha256 "203392dc3610df70b1d9e06c6e7f33960ba91b7cb09c05141febd354a7c009c7"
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
