class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.2"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.2/ensemble-cli-0.9.2-darwin-arm64.tar.gz"
      sha256 "9288d533bc0453c4b4b0a30fccae3d71a14f67aaa05db940ff1b60a5d054562a"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.2/ensemble-cli-0.9.2-darwin-x64.tar.gz"
      sha256 "02d08bb894b92272ff3fec509e62efeed539e44951404cf2dd14292802dbf849"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.2/ensemble-cli-0.9.2-linux-arm64.tar.gz"
      sha256 "756f1ce963f280b9cc4b793b486860e51fccbd45ceb128c3600298defff9df79"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.2/ensemble-cli-0.9.2-linux-x64.tar.gz"
      sha256 "7e1e237344344582de4bbfd568233757d53d5f29959468718e84ef0860cfea2c"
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
