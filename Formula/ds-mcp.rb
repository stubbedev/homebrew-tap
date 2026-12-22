class DsMcp < Formula
  desc "Multi-engine data-source MCP server (MySQL, Postgres, SQLite, MSSQL, ClickHouse, MongoDB, Redis)"
  homepage "https://github.com/stubbedev/ds-mcp"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/ds-mcp/releases/download/v0.5.0/ds-mcp_v0.5.0_darwin_arm64.tar.gz"
      sha256 "899a6049b0abbe89c8aef6a8f572c174dd29a766902c03c34ec2ee1fbba313b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/stubbedev/ds-mcp/releases/download/v0.5.0/ds-mcp_v0.5.0_linux_arm64.tar.gz"
      sha256 "99b891dd1197f67afeba23f15c39123300b94eeea094ad7cef02ac247428e9b2"
    else
      url "https://github.com/stubbedev/ds-mcp/releases/download/v0.5.0/ds-mcp_v0.5.0_linux_amd64.tar.gz"
      sha256 "9d51cc7d4c23c7a241aa5df5e8a87eda19edf6ac195202fddafc7be09cb738c8"
    end
  end

  def install
    bin.install "ds-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ds-mcp --version")
  end
end
