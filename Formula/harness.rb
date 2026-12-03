class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "0.0.94"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v0.0.94/harness_darwin_arm64"
      sha256 "26903a84f2816e5e62b7b12e25518c49bf71cd4e8597393ad31dd79efa2bc588"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v0.0.94/harness_linux_amd64"
      sha256 "97da43174900ec13208bb7859acca28fded0b590f857de9c385163b4081c5dd1"
    else
      url "https://github.com/stubbedev/harness/releases/download/v0.0.94/harness_linux_arm64"
      sha256 "b7c2a206fdc94cc3d4c8a9345fce907d2b40274198b28fba169fc3a92d90582f"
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
