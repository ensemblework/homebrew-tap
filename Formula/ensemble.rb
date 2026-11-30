class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.7"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.7/ensemble-cli-0.9.7-darwin-arm64.tar.gz"
      sha256 "d48fb1a37c8aa392f589a3007f5b9a3af1b63aac0e26b1a40df44cbff0525143"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.7/ensemble-cli-0.9.7-darwin-x64.tar.gz"
      sha256 "3012d296217bee0d49565541752a782e660e020a5aefa263cb6467a225e273d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.7/ensemble-cli-0.9.7-linux-arm64.tar.gz"
      sha256 "facf6bbc18554c68d1ca6e2d0ecf9ee0fd368302db6f5652bc98008d342db639"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.7/ensemble-cli-0.9.7-linux-x64.tar.gz"
      sha256 "e8eaa0ac3865f77a16875104e811cba423bfdb5e621679b061e2765eef0109d2"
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
