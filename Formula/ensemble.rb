class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.8"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.8/ensemble-cli-0.9.8-darwin-arm64.tar.gz"
      sha256 "30a0d57f94d8ed8889f50eff5264e8aae1a1fa4e8ac0ee44f7a716f8c66eef4d"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.8/ensemble-cli-0.9.8-darwin-x64.tar.gz"
      sha256 "aeb7b319d99c5a3c864a0b44a7eaccf39c046ecb5ed6bdac995bc128b1a3b4e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.8/ensemble-cli-0.9.8-linux-arm64.tar.gz"
      sha256 "348bcf63596906accdd17e842a9500ba2cd2c7df9e7ff41db7a6366f6ed9194d"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.8/ensemble-cli-0.9.8-linux-x64.tar.gz"
      sha256 "55c035b8636ddccc4f05724f5219d6609b46a1f60dd4d0635c50abda0bcdcbcb"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/ensemble"
  end

  service do
    run [opt_bin/"ensemble", "runner", "start", "--foreground"]
    keep_alive true
    log_path var/"log/ensemble-runner.log"
    error_log_path var/"log/ensemble-runner.err.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ensemble --version")
  end
end
