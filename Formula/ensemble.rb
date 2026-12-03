class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.17"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.17/ensemble-cli-0.9.17-darwin-arm64.tar.gz"
      sha256 "1278ccea637ffb6f93f44f9380d43a44d1663e571b9a444d8078e275d9008388"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.17/ensemble-cli-0.9.17-darwin-x64.tar.gz"
      sha256 "9bb6de43dd7daa77110f8ffa308d0b0f077de20cdee0f6dafaa6683889f0114c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.17/ensemble-cli-0.9.17-linux-arm64.tar.gz"
      sha256 "97e3e077f00af5cd4bbf155e453448bafe03e82c7fa12b2fe5c0d56c12664ad2"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.17/ensemble-cli-0.9.17-linux-x64.tar.gz"
      sha256 "e843de585b7c7e108bfa4ffd0f762f980f62efb88ef17f6b2620fd4641777470"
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
