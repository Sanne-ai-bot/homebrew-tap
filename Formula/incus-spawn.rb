class IncusSpawn < Formula
  desc "Safe sandboxes for AI coding agents"
  homepage "https://isx.run"
  version "0.6.5"
  license "Apache-2.0"

  url "https://github.com/Sanne/incus-spawn/releases/download/v#{version}/incus-spawn-macos-aarch64"
  sha256 "d0cb050060cf6c15aeedc267cdfb02a49b910b82aa7a4778427c1e60b591c248"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  resource "isx-proxy" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.5/isx-proxy-macos-aarch64"
    sha256 "b6044e9b156290e0a8daa24af72428539019a5f26ce8c417799dac83bcfb8fd3"
  end

  resource "isx-vm" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.5/isx-vm-macos-aarch64"
    sha256 "effb452e820d7abad86a88c9b628da864600cf52fad517e80c51f83cad9dc7e7"
  end

  resource "git-remote-isx" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.5/git-remote-isx"
    sha256 "3a0d717f18c6d35fc27266e291e3b91f725cdc17b272db7b2995abe4b72cf4b6"
  end

  resource "completions" do
    url "https://github.com/Sanne/incus-spawn/releases/download/v0.6.5/completions.tar.gz"
    sha256 "a617e0310ddfb4b7790831ca799eae9f27198af8559fb4b6e0274564fe7201ac"
  end

  def install
    bin.install "incus-spawn-macos-aarch64" => "isx"

    resource("isx-proxy").stage do
      bin.install "isx-proxy-macos-aarch64" => "isx-proxy"
    end

    resource("isx-vm").stage do
      bin.install "isx-vm-macos-aarch64" => "isx-vm"
    end

    resource("git-remote-isx").stage do
      bin.install "git-remote-isx"
    end

    resource("completions").stage do
      bash_completion.install "isx.bash" => "isx"
      zsh_completion.install "_isx"
      fish_completion.install "isx.fish"
    end
  end

  def caveats
    <<~EOS
      incus-spawn has been installed as 'isx'.

      First-time setup (required):
        isx init

      This will:
        - Generate MITM CA certificate
        - Configure Claude API and GitHub credentials
        - Install VM and proxy as macOS services (auto-start at login)

      To build your first template:
        isx build tpl-java

      To launch the interactive TUI:
        isx

      Upgrading from isx 0.5.3 or earlier, whose VM ran under vfkit:
        quit the isx TUI and every isx mcp, then run
        isx proxy restart
        isx vm restart
      Afterwards brew autoremove removes vfkit. Details:
      https://isx.run/docs/faq#how-do-i-upgrade-a-mac-whose-vm-ran-with-vfkit

      Documentation: https://isx.run/docs
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/isx --version")
  end
end
