# mgrupenhoff/homebrew-tap

Homebrew casks and formulae for my builds.

```sh
brew tap mgrupenhoff/tap
brew trust mgrupenhoff/tap   # Homebrew 7+ asks you to trust third-party taps
brew install --cask mgrupenhoff/tap/dpimanager
brew install mgrupenhoff/tap/safari-mcp
brew install mgrupenhoff/tap/asimov
brew install --cask mgrupenhoff/tap/safari-mcp-extension   # also installs safari-mcp
```

| Name | What |
|---|---|
| `asimov` (formula) | [asimov](https://github.com/mgrupenhoff/asimov), a fork of [AsimovMac/asimov](https://github.com/AsimovMac/asimov) with unmerged changes (`[cache] read = false` for a full scan on every run), built from fork tags (`v<upstream>-mg.<n>`). Replaces homebrew/core's `asimov`: uninstall that first, and use `brew services start mgrupenhoff/tap/asimov`. |
| `dpimanager` (cask) | [DPIManager](https://github.com/mgrupenhoff/MacOS-DPIManager), a fork of [HasBrain/MacOS-DPIManager](https://github.com/HasBrain/MacOS-DPIManager) with unmerged fixes. Ad-hoc signed and not notarized. |
| `safari-mcp` (formula) | [safari-mcp](https://github.com/mgrupenhoff/safari-mcp), a fork of [achiya-automation/safari-mcp](https://github.com/achiya-automation/safari-mcp) with unmerged changes, built from fork release tags (`v<upstream>-mg.<n>`). `brew services start safari-mcp` runs the shared HTTP daemon; see `brew info` for the token and settings file. Conflicts with `achiya-automation/tap/safari-mcp`. |
| `safari-mcp-extension` (cask) | The Safari MCP extension app, the notarized `Safari-MCP.app.zip` from [achiya-automation/safari-mcp](https://github.com/achiya-automation/safari-mcp/releases) releases. Optional; depends on the `safari-mcp` formula. Enabling it in Safari and pairing stay manual; see the cask's caveats. |

Casks and formulae are updated automatically: a daily workflow checks each one's latest release with `brew livecheck` and commits the new version and checksum. Run it right after a release with `gh workflow run autobump.yml -R mgrupenhoff/homebrew-tap`.
