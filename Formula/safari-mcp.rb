class SafariMcp < Formula
  desc "Safari browser automation for AI agents via Model Context Protocol (fork build)"
  homepage "https://github.com/mgrupenhoff/safari-mcp"
  url "https://github.com/mgrupenhoff/safari-mcp/releases/download/v2.25.0-mg.1/safari-mcp-2.25.0-mg.1.tgz"
  version "2.25.0-mg.1"
  sha256 "f7c1c689d384930a229196e751dc356b32d9d125f88d9e0b75849afd21000bd6"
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
      The service runs one shared HTTP daemon for every MCP client and requires a
      bearer token. Create the token before starting it:
        mkdir -p ~/.config && (umask 077; openssl rand -hex 32 > ~/.config/safari-mcp-token)
        brew services start safari-mcp

      Then point each client at it, for example:
        { "type": "http", "url": "http://127.0.0.1:9225/mcp",
          "headers": { "Authorization": "Bearer <token>" } }

      Other settings, such as SAFARI_MCP_ALLOW_USER_TABS=1, go in
      ~/.config/safari-mcp/env as KEY=VALUE lines; restart the service after editing it.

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
