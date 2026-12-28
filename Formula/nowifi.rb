# typed: strict
# frozen_string_literal: true

# Formula for the nowifi CLI binary releases.
class Nowifi < Formula
  desc "Captive portal bypass and Wi-Fi password recovery for macOS and Linux"
  homepage "https://github.com/MikkoParkkola/nowifi"
  version "0.18.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/MikkoParkkola/nowifi/releases/download/v0.18.0/nowifi-darwin-arm64.tar.gz"
      sha256 "db84fb8605938238d85b40fd52f238b99ab0cada9b2cf37591f780849a4b272e"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/nowifi/releases/download/v0.18.0/nowifi-darwin-amd64.tar.gz"
      sha256 "237213a145f432b3f9ccc8c70ff67aec97ddfa191fcf588489f91327ed1091e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MikkoParkkola/nowifi/releases/download/v0.18.0/nowifi-linux-arm64.tar.gz"
      sha256 "6383fe17e6dd1455e141bf2e3aa5697d79fd9e3a73215b371c7599f351b58b11"
    end
    on_intel do
      url "https://github.com/MikkoParkkola/nowifi/releases/download/v0.18.0/nowifi-linux-amd64.tar.gz"
      sha256 "2c89ee2349bbc2ad2d91deb3d42733abbba66043c9b165eb9aa826acaf22918e"
    end
  end

  depends_on "aircrack-ng"
  depends_on "hashcat"
  depends_on "hcxtools"
  depends_on "hcxdumptool"
  depends_on "reaver"
  depends_on "iodine"
  depends_on "hans"
  depends_on "dnscrypt-proxy"

  def install
    pattern = OS.mac? ? "nowifi-darwin-*" : "nowifi-linux-*"
    binary = Dir[pattern].first
    odie "no nowifi binary in tarball" unless binary
    bin.install binary => "nowifi"
    return unless OS.mac?

    helper = Dir["nowifi-helper-darwin-*"].first
    odie "no nowifi privileged helper in macOS tarball" unless helper
    bin.install helper => "nowifi-helper"
  end

  def post_install
    # Complete supported offline preparation while the machine is online.
    system bin/"nowifi", "tools", "install", "--all", "--yes"
  end

  def caveats
    <<~EOS
      Bully is not available as a supported Homebrew package, and ntpescape has
      no verified package source. Install local builds if needed, then run
      `nowifi tools check --json` for an exact report.
      Password attacks use built-in candidates or a user-supplied local file;
      nowifi does not download a password corpus implicitly.
      Wireless adapter drivers and monitor-mode/injection support are hardware-
      and OS-specific; this formula does not install universal adapter drivers.
      On macOS, approve the fixed network helper from the GUI or run
      `sudo nowifi privilege install`. Check readiness with `nowifi preflight`.
    EOS
  end

  test do
    assert_match "nowifi", shell_output("#{bin}/nowifi --version")
  end
end
