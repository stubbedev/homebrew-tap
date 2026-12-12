class DsMcp < Formula
  desc "Multi-engine data-source MCP server (MySQL, Postgres, SQLite, MSSQL, ClickHouse, MongoDB, Redis)"
  homepage "https://github.com/stubbedev/ds-mcp"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/stubbedev/ds-mcp/releases/download/v0.4.2/ds-mcp_v0.4.2_aarch64-apple-darwin.tar.gz"
      sha256 "a5635c7125c8b09b40ffede48b628d02995c558e29d038f0bca50f6d3e282041"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/stubbedev/ds-mcp/releases/download/v0.4.2/ds-mcp_v0.4.2_aarch64-unknown-linux-musl.tar.gz"
      sha256 "563a5635d04b6cc7ff76936fd86dcd6a0c7605e3c61b5916c89190dbf6e200f1"
    else
      url "https://github.com/stubbedev/ds-mcp/releases/download/v0.4.2/ds-mcp_v0.4.2_x86_64-unknown-linux-musl.tar.gz"
      sha256 "38d8dd41bb0e80843f5a18583598485c5e966f62cd408a6a357236e84a2d65a1"
    end
  end

  def install
    bin.install "ds-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ds-mcp --version")
  end
end
