class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.21"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.21/ensemble-cli-0.9.21-darwin-arm64.tar.gz"
      sha256 "46e4582f834a2e1294578c314eb98ad500c6d3f6fffa76280b413843e063be11"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.21/ensemble-cli-0.9.21-darwin-x64.tar.gz"
      sha256 "cd2edb0ffa537982538b158f6dd7f0a58039198aa5881d5b7ff43bb145495a57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.21/ensemble-cli-0.9.21-linux-arm64.tar.gz"
      sha256 "8f618f211247dafcc29448eb2cc689faab140efd22bb2377c0073f7aadfe0f9c"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.21/ensemble-cli-0.9.21-linux-x64.tar.gz"
      sha256 "c48a028ecbeda01a4240687abe3de33d73b6a3c590ed6687f836c2a6abcbabf8"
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
