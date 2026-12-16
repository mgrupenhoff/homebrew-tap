class SafariMcp < Formula
  desc "Safari browser automation for AI agents via Model Context Protocol (fork build)"
  homepage "https://github.com/mgrupenhoff/safari-mcp"
  url "https://github.com/mgrupenhoff/safari-mcp/releases/download/v2.25.0-mg.4/safari-mcp-2.25.0-mg.4.tgz"
  version "2.25.0-mg.4"
  sha256 "e374bb70590ae68e970eaaa50eb211ec7bf6a874b13d1cc5a397ea710e975b0a"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+-mg\.\d+)$/i)
    strategy :github_releases
  end

  depends_on :macos
  depends_on "node"

  conflicts_with "achiya-automation/tap/safari-mcp", because: "both install a `safari-mcp` binary"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  def caveats
    <<~EOS
      Without a service, point each MCP client at safari-mcp-attach. The first
      client starts one shared daemon, later clients join it, and it exits after
      5 idle minutes:
        { "type": "stdio", "command": "safari-mcp-attach" }

      Or run one shared HTTP daemon as a service. It requires a bearer token;
      create it before starting the service:
        mkdir -p ~/.config && (umask 077; openssl rand -hex 32 > ~/.config/safari-mcp-token)
        brew services start mgrupenhoff/tap/safari-mcp

      Then point each client at it, for example:
        { "type": "http", "url": "http://127.0.0.1:9225/mcp",
          "headers": { "Authorization": "Bearer <token>" } }

      The optional Safari extension installs with:
        brew install --cask mgrupenhoff/tap/safari-mcp-extension
    EOS
  end

  service do
    run opt_bin/"safari-mcp"
    environment_variables SAFARI_MCP_HTTP:            "1",
                          SAFARI_MCP_HTTP_TOKEN_FILE: "#{Dir.home}/.config/safari-mcp-token",
                          PATH:                       std_service_path_env
    keep_alive true
    log_path var/"log/safari-mcp.log"
    error_log_path var/"log/safari-mcp.log"
  end

  test do
    assert_predicate bin/"safari-mcp", :executable?
  end
end
