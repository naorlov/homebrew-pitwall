# Written by `go run ./scripts/release package` from packaging/homebrew/pitwall.rb.tmpl in
# naorlov/pitwall; edit the template there, not this file.
class Pitwall < Formula
  desc "Live plan pane beside a Claude Code, Kimi Code or pi session"
  homepage "https://github.com/naorlov/pitwall"
  version "0.4.27"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/naorlov/pitwall/releases/download/v0.4.27/pitwall_0.4.27_darwin_arm64.tar.gz"
      sha256 "908d1e6194a27f2641ab71c93207a4e6c630a85463b8a3f92e41b074f919f902"
    end
    on_intel do
      url "https://github.com/naorlov/pitwall/releases/download/v0.4.27/pitwall_0.4.27_darwin_amd64.tar.gz"
      sha256 "6ee07340c981143e6c9579f9bd27b99a96d691093ed5b9b20a49ff39f24ad789"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/naorlov/pitwall/releases/download/v0.4.27/pitwall_0.4.27_linux_arm64.tar.gz"
      sha256 "06511672ce65c872e01cb6946489e7b316dd9389570a676cd214d64149d6147b"
    end
    on_intel do
      url "https://github.com/naorlov/pitwall/releases/download/v0.4.27/pitwall_0.4.27_linux_amd64.tar.gz"
      sha256 "a2b23785ecd9e9893342f7064ae3279618894957fd0fcb9f970da927c089cee6"
    end
  end

  def install
    # The release's files keep the repo's layout, which pitwall's setup points the agents' config at,
    # under the opt path, which stays the same across upgrades.
    pkgshare.install Dir["*"], ".claude-plugin"
    bin.install_symlink pkgshare/"build/pitwall"
    bin.install_symlink pkgshare/"build/garage"
    bin.install_symlink pkgshare/"bin/pitwall-inbox-wait"
  end

  def caveats
    <<~EOS
      Run `pitwall` once: it sets itself up for Claude Code, and for Kimi Code and pi when they are
      installed. Homebrew can't edit ~/.claude itself.

      Before `brew uninstall pitwall`, run `pitwall uninstall --keep-binary`, which takes pitwall's
      hooks out of ~/.claude again.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
