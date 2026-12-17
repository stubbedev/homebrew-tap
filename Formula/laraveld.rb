class Laraveld < Formula
  desc "Laravel dev CLI (serve with reload, autoscaled queues, websockets) and MCP server"
  homepage "https://github.com/stubbedev/laraveld"
  version "1.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-darwin-arm64.tar.gz"
      sha256 "66b90e32b103fae43c5496ea5e5643162c67e4839047a820e45b1cee30529f43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-linux-arm64.tar.gz"
      sha256 "737467212deca2672bcdcd695e7f3d57697b183262799bff237b6ab3d8485e02"
    end
    on_intel do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-linux-amd64.tar.gz"
      sha256 "20035be1af40f8c6b6cc72473c0868fbb31b0d4f3ae3f432ea79e8596eed6a0f"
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
