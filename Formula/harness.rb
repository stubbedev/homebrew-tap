class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.8"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.8/harness_darwin_arm64"
      sha256 "5ce7a47ecfbf4b6f0fa4be6210566506ee43c598027da7b9c8ca076e6939f481"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.8/harness_linux_amd64"
      sha256 "9ad339e362c255276b2384ec4ad225350e3aa329f1aef89b8b716872e61cb3ae"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.8/harness_linux_arm64"
      sha256 "ffafda44a2bc7da77c4e2061e1c3c6653f4b43ba966c5d037d06faa0b8f74072"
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
