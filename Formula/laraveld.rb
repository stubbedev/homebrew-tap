class Laraveld < Formula
  desc "Laravel dev CLI (serve with reload, autoscaled queues, websockets) and MCP server"
  homepage "https://github.com/stubbedev/laraveld"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-darwin-arm64.tar.gz"
      sha256 "eaf2a53b17379e8bb0c626a3bc268869ff9897558fd265757342ded6de00e174"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-linux-arm64.tar.gz"
      sha256 "b99f7198fdb3b81ec2ab0c18862f5128ec638fb1fa69d498ca8247b2966ddb15"
    end
    on_intel do
      url "https://github.com/stubbedev/laraveld/releases/download/v#{version}/laraveld-#{version}-linux-amd64.tar.gz"
      sha256 "5772e16298bc495219c998cb708a695c2494bda8badf0ad33c52b33df25a93ad"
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
