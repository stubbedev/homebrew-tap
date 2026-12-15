class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.9"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.9/harness_darwin_arm64"
      sha256 "fc7482a4c63d2a731a50b3cc04b3fb150e947d63c420183de090ef1e6305e7ee"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.9/harness_linux_amd64"
      sha256 "d58449960043eea95ee6d5cdefcc0d78850d3b8c000bcc01bc2764939e8c2ed3"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.9/harness_linux_arm64"
      sha256 "91e31827fd7a7b5aad95ba8a8f844be218fd8951ac353d62edd88454f75201bd"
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
