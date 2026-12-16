cask "safari-mcp-extension" do
  version "2.25.0"
  sha256 "7a6680933257e4a8aede887a882b212e64c020994fd87e13c50b6819ac0e8a9c"

  url "https://github.com/achiya-automation/safari-mcp/releases/download/v#{version}/Safari-MCP.app.zip"
  name "Safari MCP"
  desc "Safari extension for the safari-mcp server"
  homepage "https://github.com/achiya-automation/safari-mcp"

  # Upstream attaches the notarized app to every release, carrying it forward
  # when a release does not rebuild the extension.
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "mgrupenhoff/tap/safari-mcp"
  depends_on macos: :monterey

  app "Safari MCP.app"

  zap trash: [
    "~/Library/Containers/com.achiya-automation.safari-mcp",
    "~/Library/Containers/com.achiya-automation.safari-mcp.Extension",
  ]

  caveats <<~EOS
    Safari only turns extensions on by hand. Once, after installing:
      1. Open Safari MCP.app and click "Quit and Open Safari Settings…".
      2. Enable Safari MCP Bridge in Safari → Settings → Extensions and allow it
         on every website (and in each Safari profile you automate).
      3. With the server running, run `safari-mcp pair`, click the Safari MCP
         toolbar button and enter the code. Pair each Safari profile once.
  EOS
end
