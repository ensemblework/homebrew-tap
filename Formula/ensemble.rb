class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.11"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.11/ensemble-cli-0.9.11-darwin-arm64.tar.gz"
      sha256 "9c85dd4123b97b47bc34c72599185f9443480c9586bc6d1ad70ad506d964ed57"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.11/ensemble-cli-0.9.11-darwin-x64.tar.gz"
      sha256 "83476f26621a97996c4f8d40309b5425097a21bb58150d7d135255506155e983"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.11/ensemble-cli-0.9.11-linux-arm64.tar.gz"
      sha256 "72556b62eec81d189b4a44361e942a4dc70cf801dd077113c1f36e5734d8376f"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.11/ensemble-cli-0.9.11-linux-x64.tar.gz"
      sha256 "44669c8f3aaad159e56f1bc241ebfdc82b49182e360e2c4d47c50f92dc24f511"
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
