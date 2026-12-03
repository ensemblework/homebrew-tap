class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.16"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.16/ensemble-cli-0.9.16-darwin-arm64.tar.gz"
      sha256 "f1f7daf0b69fe1961043685737abb3cdbba419edba4830a3d3ccf966e17b0af4"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.16/ensemble-cli-0.9.16-darwin-x64.tar.gz"
      sha256 "9a6a0dbfd91776f04814bcb45c642d87e0b5a0392385802429745897862e1523"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.16/ensemble-cli-0.9.16-linux-arm64.tar.gz"
      sha256 "ae76b1b973f11f81e600dc5888ecb5faaf580019544d5871ce7165ad128c8aa9"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.16/ensemble-cli-0.9.16-linux-x64.tar.gz"
      sha256 "e438838e5c605e36c741e19dbb3f8432bb5366f997a64383e3137c8b7f629474"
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
