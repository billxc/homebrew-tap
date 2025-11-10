class Gfv < Formula
  desc "Git File Vault - Manage your dotfiles and configuration files across machines"
  homepage "https://github.com/billxc/git-file-vault"
  version "dev-20251110-041853"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/billxc/git-file-vault/releases/download/dev-20251110-041853/gfv-macos-arm64"
      sha256 "47e7bc5196e34911b7ce15c0788afb6f0b3be170dad5647d78ba4df2083f456b"
    else
      url "https://github.com/billxc/git-file-vault/releases/download/dev-20251110-041853/gfv-macos-x86_64"
      sha256 "2986b96f4cf847db3cc3e47b5e1b6840f08b1b829fe053328fdd05c1728a4ecd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/billxc/git-file-vault/releases/download/dev-20251110-041853/gfv-linux-arm64"
      sha256 "1fc3d36ca9cedeb1e64c6e339b72ad387be8ecdfbea2c902a6395be81b43be29"
    else
      url "https://github.com/billxc/git-file-vault/releases/download/dev-20251110-041853/gfv-linux-x86_64"
      sha256 "6c6f14b8f680760d02c8e1784dafabae5103a5b4ce56db6cd26ccfb010c3a02c"
    end
  end

  def install
    # 二进制文件直接下载，需要重命名为 gfv
    bin.install Dir["gfv*"].first => "gfv"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gfv --version")
    assert_match "Git File Vault", shell_output("#{bin}/gfv --help")
    system "#{bin}/gfv", "init", "--help"
  end
end
