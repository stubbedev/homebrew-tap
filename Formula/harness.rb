class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "0.0.100"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v0.0.100/harness_darwin_arm64"
      sha256 "7197d6732039f2f4b29c7f2e8a959c159ebc78ce20f07555e8c66df906464c54"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v0.0.100/harness_linux_amd64"
      sha256 "9e7d57a07b59896fff253eedf70819518133593e31ce97b720e34dd7fa7a09ee"
    else
      url "https://github.com/stubbedev/harness/releases/download/v0.0.100/harness_linux_arm64"
      sha256 "e55440aca270cec11d0a2fb1ac41a5e2835ef89c81a4668aa1cc74114ce8e203"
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
