class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.1"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.1/ensemble-cli-0.9.1-darwin-arm64.tar.gz"
      sha256 "d823a1a9d0c9149349e4cded327d8c1d6cc0240bd040ddfe1491a5bcfc5fde7f"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.1/ensemble-cli-0.9.1-darwin-x64.tar.gz"
      sha256 "85c46973a87f54580e2dba82d6e86bc0e51e32c206b486b76ebd7371e0e9ad56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.1/ensemble-cli-0.9.1-linux-arm64.tar.gz"
      sha256 "1be9156d8cf66726a5458602b5d752eb17a3c0950e4249e7b665acbc5cf6c071"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.1/ensemble-cli-0.9.1-linux-x64.tar.gz"
      sha256 "6154e0730981d3d6a3c1c76d6432805d0f3a663eff6ce4e63f1ce145ab760db8"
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
