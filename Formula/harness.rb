class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.2"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.2/harness_darwin_arm64"
      sha256 "6b21c20ba3c65b1e9e809b8dfa9c79b29bcc45386a2e064acbde27c1f7c5537f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.2/harness_linux_amd64"
      sha256 "b363fd73f47056135ec2de4fb1a238eb4ba29d0ead609039ae2c12fa180b1cf0"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.2/harness_linux_arm64"
      sha256 "d18af74f22ec551ea620e81313f27975252ab52eb82b0f9aa74ce936e314640e"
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
