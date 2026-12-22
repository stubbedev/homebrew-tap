class Laraveld < Formula
  desc "Laravel dev CLI (serve with reload, autoscaled queues, websockets) and MCP server"
  homepage "https://github.com/stubbedev/laraveld"
  version "2.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-darwin-arm64.tar.gz"
      sha256 "e206da8e16fc71124152be07d15313d48671cceb6e4e24d70072f2ad0b9a75a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-linux-arm64.tar.gz"
      sha256 "35d813f172f5ac67ee216eb5aae3b142dbce94e374d1329380a751b9a512c22c"
    end
    on_intel do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-linux-amd64.tar.gz"
      sha256 "cad6595b974a0c745282feaf50a3393b46bebd69384bbd359983ccb7b65fa771"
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
