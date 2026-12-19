class Asimov < Formula
  desc "Exclude development dependencies from Time Machine backups (fork build)"
  homepage "https://github.com/mgrupenhoff/asimov"
  url "https://github.com/mgrupenhoff/asimov/archive/refs/tags/v0.12.0-mg.1.tar.gz"
  version "0.12.0-mg.1"
  sha256 "b2a54e13ee3505ddb33ad3979bb2d22e059568e0eedae967d9c0523791c4dfc2"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+-mg\.\d+)$/i)
    strategy :git
  end

  deny_network_access!

  def install
    bin.install "bin/asimov"
    libexec.install "lib/asimov"
    pkgshare.install Dir["data/*"]
  end

  def caveats
    <<~EOS
      This replaces homebrew/core's asimov; uninstall that first. Name the tap
      when you manage the service, or brew services picks the core formula:
        brew services start mgrupenhoff/tap/asimov

      To make the daily run a full scan, add to ~/.config/asimov/config:
        [cache]
        read = false
    EOS
  end

  service do
    run opt_bin/"asimov"
    run_type :interval
    interval 86400
  end

  test do
    assert_match "No new directories to exclude", shell_output(bin/"asimov")
  end
end
