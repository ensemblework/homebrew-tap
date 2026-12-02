class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.15"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.15/ensemble-cli-0.9.15-darwin-arm64.tar.gz"
      sha256 "087ad80b3a75908616dfeb99213266191ad84abb6bc88f7070ef8764b3a6b532"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.15/ensemble-cli-0.9.15-darwin-x64.tar.gz"
      sha256 "130c6e7813a66eeee5468ae50725bbac5e674514432e74a223412d19c7364e22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.15/ensemble-cli-0.9.15-linux-arm64.tar.gz"
      sha256 "ece954abbfe6b046f01b7f551c6536e72e9e8bed051ddf00f82ca3012fca0e9f"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.15/ensemble-cli-0.9.15-linux-x64.tar.gz"
      sha256 "dd030a38c42346d0d05a9c07c4768a1d7c3c7be7bb8e8e5d31ea41ee66f1ec3a"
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
