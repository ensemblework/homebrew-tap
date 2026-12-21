class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.22"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.22/ensemble-cli-0.9.22-darwin-arm64.tar.gz"
      sha256 "3849b4eaa360ff6e11b9e3ce0450b710b8016d8b30ecd9744a5b59cd0b1f8a6e"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.22/ensemble-cli-0.9.22-darwin-x64.tar.gz"
      sha256 "2438c437f81152901089350c2b18aafbac77739a153c3650f2c42ac7d22702a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.22/ensemble-cli-0.9.22-linux-arm64.tar.gz"
      sha256 "7a3d219da432840fe6a2f3706db7ab57b6f06b5640a63381a5d6e44e803f1d4a"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.22/ensemble-cli-0.9.22-linux-x64.tar.gz"
      sha256 "1362411801ead1ed6d49ef29ce31608e610964a461dcedbde54c618e07f409bd"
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
