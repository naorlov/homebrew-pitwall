# Written by `go run ./scripts/release package` from packaging/homebrew/pitwall.rb.tmpl in
# naorlov/pitwall; edit the template there, not this file.
class Pitwall < Formula
  desc "Live plan pane beside a Claude Code, Kimi Code or pi session"
  homepage "https://github.com/naorlov/pitwall"
  version "0.4.28"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/naorlov/pitwall/releases/download/v0.4.28/pitwall_0.4.28_darwin_arm64.tar.gz"
      sha256 "53c3d79814de0e56e646db6ac658bc5d8e9c6fc25e6a9f84952ac9e962cee02b"
    end
    on_intel do
      url "https://github.com/naorlov/pitwall/releases/download/v0.4.28/pitwall_0.4.28_darwin_amd64.tar.gz"
      sha256 "4267a1bb694ff06c89fa9fbeab63078fae46babb641fecfb84d287952077daff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/naorlov/pitwall/releases/download/v0.4.28/pitwall_0.4.28_linux_arm64.tar.gz"
      sha256 "6cfe828ee1d9feee5eb11596417e80ac64127c998d9acebcf00fe8872d7364ce"
    end
    on_intel do
      url "https://github.com/naorlov/pitwall/releases/download/v0.4.28/pitwall_0.4.28_linux_amd64.tar.gz"
      sha256 "9e2701d0bd8fc18c6cab7830cc740a6648f3d7740f0ca6c16b607c741e76ed0f"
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
