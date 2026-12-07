class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "0.0.99"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v0.0.99/harness_darwin_arm64"
      sha256 "79968bc50061881e032bb34c8baa95dcc2d4040b3e10d9640875184997187b8d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v0.0.99/harness_linux_amd64"
      sha256 "e219e2b05de7b4fd68ab775c90c6712b8e4c88780a3cfd20568df1c2a5a9498d"
    else
      url "https://github.com/stubbedev/harness/releases/download/v0.0.99/harness_linux_arm64"
      sha256 "a02274d996b92e84f2f8c8de01659530a42e2b51c232fa2e04bb93d502e7fd87"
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
