class Laraveld < Formula
  desc "Laravel dev CLI (serve with reload, autoscaled queues, websockets) and MCP server"
  homepage "https://github.com/stubbedev/laraveld"
  version "1.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-darwin-arm64.tar.gz"
      sha256 "e1b20004094e47d7ad45c49a29c281e8ce9acfe5753b0b3a628f5ec7c085f6b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-linux-arm64.tar.gz"
      sha256 "6932cbeaeda2b0ef26aa705c470fecd61bdd45c35a53f2ffe9e5a0c637bf705d"
    end
    on_intel do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-linux-amd64.tar.gz"
      sha256 "e6489fe6a20ed9da1c62a43df793054e1b32307636186792a5baf525f2bd67a5"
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
