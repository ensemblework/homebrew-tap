class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.4"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.4/ensemble-cli-0.9.4-darwin-arm64.tar.gz"
      sha256 "a765c56e6f0a75c3f044a9eb354e7cda89a9b3c36cbc301ced948d4e8da81bf3"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.4/ensemble-cli-0.9.4-darwin-x64.tar.gz"
      sha256 "b61eb9baaaa4d5bf89898bee98b6860de8e8ead68afa0c81cdcb35bc145cc2f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.4/ensemble-cli-0.9.4-linux-arm64.tar.gz"
      sha256 "d6e3f597ff55a2a6471550e11d19727aad30585a2b3692daac2c2c4d8d9ddd4a"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.4/ensemble-cli-0.9.4-linux-x64.tar.gz"
      sha256 "c1cef682a3445151627a9878e1232d0d0fc08a32d07129f25796351014d23638"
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
