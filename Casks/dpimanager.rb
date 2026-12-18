cask "dpimanager" do
  version "1.1.0-mg.1"
  sha256 "e7cf41df8f471d790b62b408bcba4a48ef6453370e4bd72f902d868b5b564211"

  url "https://github.com/mgrupenhoff/MacOS-DPIManager/releases/download/v#{version}/DPIManager-v#{version}.zip"
  name "DPIManager"
  desc "Write HiDPI display overrides for external monitors (fork build)"
  homepage "https://github.com/mgrupenhoff/MacOS-DPIManager"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+-mg\.\d+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sequoia

  app "DPIManager.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper would block it
  # on first launch. Installing from this tap is the trust decision.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/DPIManager.app"]
  end

  # No `uninstall launchctl:`: Homebrew runs it on upgrades too, which would
  # remove the display watcher's agent each time. The watcher removes its own
  # plist when the app is deleted while it runs; zap covers the rest.
  zap trash: [
    "~/Library/LaunchAgents/com.munge.DPIManager.watcher.plist",
    "~/Library/Preferences/com.munge.DPIManager.plist",
    "~/Library/Saved Application State/com.munge.DPIManager.savedState",
  ]
end
