class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.10"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.10/harness_darwin_arm64"
      sha256 "0d2086c5536c47cbf59b843ccdc1519ab6cc0d41fc9385a7abaed1eb5b9a6d24"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.10/harness_linux_amd64"
      sha256 "1717923d0b35c2c1376f3346a34fc15d62bb1450a87f85b62902f3a7c2883d87"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.10/harness_linux_arm64"
      sha256 "f1da265ab26a5e3233f8c7367116b18be1df69a9d6a3fc4548b339898f8ad017"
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
