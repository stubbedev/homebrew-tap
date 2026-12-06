class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "0.0.97"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v0.0.97/harness_darwin_arm64"
      sha256 "f5e2cd5a0684b526841bfaff047570bc0c266f2935276b95b75ab160ee05bc97"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v0.0.97/harness_linux_amd64"
      sha256 "7e67e99b533e115cdfef0d5253b8697ccff269799bee329e7e5e91decac225d6"
    else
      url "https://github.com/stubbedev/harness/releases/download/v0.0.97/harness_linux_arm64"
      sha256 "eaf4b78cbc4af102ce86b096978d9cc2b5a872e22ed6bddc3ee40aa92a1c7351"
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
