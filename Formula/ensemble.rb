class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.0"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.0/ensemble-cli-0.9.0-darwin-arm64.tar.gz"
      sha256 "24f713d16278c67a8349ceebf34b8aa7b0a6a81805fc846909b73155f1a3a281"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.0/ensemble-cli-0.9.0-darwin-x64.tar.gz"
      sha256 "afaa32a22e97a7364a6f060c193cdfd627ba3cf352f37fcfde14b3a4eb0f324b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.0/ensemble-cli-0.9.0-linux-arm64.tar.gz"
      sha256 "da5bb5619be798d1650774e9b97a815344c9c3749e9fd95e36ba442df8134adf"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.0/ensemble-cli-0.9.0-linux-x64.tar.gz"
      sha256 "a48aea2518d7d81fd575a2445be1662467c047d7bfe8e5b8d97b7455a384bec0"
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
