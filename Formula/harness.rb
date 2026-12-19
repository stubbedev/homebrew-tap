class Harness < Formula
  desc "Terminal-based AI coding assistant"
  homepage "https://github.com/stubbedev/harness"
  version "1.0.13"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/harness/releases/download/v1.0.13/harness_darwin_arm64"
      sha256 "6093b923d1a4efd93cf30c4a3d97153387c88c80147c68c70b15c98574afd963"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/stubbedev/harness/releases/download/v1.0.13/harness_linux_amd64"
      sha256 "74cccbcd91f211f652eff0198fa9747c633cdedb6cecc6021ec812a546f17c80"
    else
      url "https://github.com/stubbedev/harness/releases/download/v1.0.13/harness_linux_arm64"
      sha256 "b98c400bd10b921a85bbb40a31b23690dad72ee70bd9494c0168989ce24afb12"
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
