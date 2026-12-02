class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "0.0.93"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v0.0.93/harness_darwin_arm64"
      sha256 "bef65f549352329038cf46d55c6120980177d7f19bf93837b03058e1190070a5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v0.0.93/harness_linux_amd64"
      sha256 "3b733be5588476858add1ef87026e2a7e7af9fa15528c23aeb4a436a6a83b24f"
    else
      url "https://github.com/stubbedev/harness/releases/download/v0.0.93/harness_linux_arm64"
      sha256 "9fb5c434d309d523295e1dcb4c79602c9dfb0dbbdf790dac438b14690f69218b"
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
