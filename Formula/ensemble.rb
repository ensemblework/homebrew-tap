class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.9"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.9/ensemble-cli-0.9.9-darwin-arm64.tar.gz"
      sha256 "7021ae303e718f99c06b01f9b02a6dc21d44c9fd311486aa6c5a0ded8caf6d17"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.9/ensemble-cli-0.9.9-darwin-x64.tar.gz"
      sha256 "140ed110ba30797249a1579d55643f4e82127cbdd21ece1967bc596d4af45e26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.9/ensemble-cli-0.9.9-linux-arm64.tar.gz"
      sha256 "33828ee544063db30034e8495a5ca71c124de21c57fc3dc8f0b227b3bcf60bda"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.9/ensemble-cli-0.9.9-linux-x64.tar.gz"
      sha256 "0a2f508bb2e0b28cc29d34153f47b80398d39beb5eb1b9fc2365b1779a6e342f"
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
