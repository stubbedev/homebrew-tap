class Laraveld < Formula
  desc "Laravel dev CLI (serve with reload, autoscaled queues, websockets) and MCP server"
  homepage "https://github.com/stubbedev/laraveld"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-darwin-arm64.tar.gz"
      sha256 "786a584bf53f9337deb260104942019fa5f0682585ce4505003fa59b1605941e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-linux-arm64.tar.gz"
      sha256 "de05ff30502cb2f1de5d5f1240dfd8318f16403574a8a03e3b6889d4665ba92b"
    end
    on_intel do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-linux-amd64.tar.gz"
      sha256 "62b796548371c0cee9f9bf8029bc7ffdd121999650de7d41ef7ddbbb47d2e15d"
    end
  end

  def install
    bin.install "laraveld"
    generate_completions_from_executable(bin/"laraveld", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/laraveld --version")
  end
end
