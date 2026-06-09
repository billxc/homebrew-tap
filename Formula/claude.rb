class Claude < Formula
  desc "Anthropic's official CLI for Claude (Claude Code)"
  homepage "https://docs.anthropic.com/claude/docs/claude-code"
  version "2.1.148"
  license "Anthropic Commercial Terms of Service"

  on_macos do
    if Hardware::CPU.arm?
      url "https://downloads.claude.ai/claude-code-releases/#{version}/darwin-arm64/claude"
      sha256 "f4a1860d3d9b01653dde4183e2f1216ca9e0c1a404dd63caa4edf07c904102aa"
    else
      url "https://downloads.claude.ai/claude-code-releases/#{version}/darwin-x64/claude"
      sha256 "7c52d8419cc22b8355c6309d4542df32b3f245d1a7c3329a30797244ef3c4629"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.claude.ai/claude-code-releases/#{version}/linux-arm64/claude"
      sha256 "b53c29b1fe003372636048c16d57a74f1ca2c57d8413dd5b14e2ca77710823ed"
    else
      url "https://downloads.claude.ai/claude-code-releases/#{version}/linux-x64/claude"
      sha256 "3b38836a1801a6397f8431c6a62b127ce47e3e9d103c1a700fca7f9c8ab5f8ac"
    end
  end

  def install
    bin.install "claude"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claude --version")
  end
end
