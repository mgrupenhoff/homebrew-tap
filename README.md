# mgrupenhoff/homebrew-tap

Homebrew casks for my builds.

```sh
brew tap mgrupenhoff/tap
brew trust mgrupenhoff/tap   # Homebrew 7+ asks you to trust third-party taps
brew install --cask mgrupenhoff/tap/dpimanager
```

| Cask | App |
|---|---|
| `dpimanager` | [DPIManager](https://github.com/mgrupenhoff/MacOS-DPIManager), a fork of [HasBrain/MacOS-DPIManager](https://github.com/HasBrain/MacOS-DPIManager) with unmerged fixes. Ad-hoc signed and not notarized. |

Casks are updated automatically: a daily workflow checks each cask's latest release with `brew livecheck` and commits the new version and checksum. Run it right after a release with `gh workflow run autobump.yml -R mgrupenhoff/homebrew-tap`.
