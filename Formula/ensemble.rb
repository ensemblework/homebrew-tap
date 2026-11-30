class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.6"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.6/ensemble-cli-0.9.6-darwin-arm64.tar.gz"
      sha256 "559a5ab142c0cac274845cd2bdf179e3e67a8b0283e7f4227d760c1ee90f2357"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.6/ensemble-cli-0.9.6-darwin-x64.tar.gz"
      sha256 "9d04fd79b84bf7c21ce6566532bfa644df41b4ca033b2424de943ff7cdfef090"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.6/ensemble-cli-0.9.6-linux-arm64.tar.gz"
      sha256 "6ee22564bea7b956efbd15319108eef75ce3123155b429aad22c5672758d95f1"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.6/ensemble-cli-0.9.6-linux-x64.tar.gz"
      sha256 "3b139008abc75c79e8b9619a2158783f2db46b6a86c981a5c2fe2043719765c4"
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
