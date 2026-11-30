class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.5"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.5/ensemble-cli-0.9.5-darwin-arm64.tar.gz"
      sha256 "e3ef216d6a3230d00110ec31d3cce34ee15ae952aa1f4c72f15e4391ef1a9bef"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.5/ensemble-cli-0.9.5-darwin-x64.tar.gz"
      sha256 "738fbca00cf2cec4324f76d54a384df6a907e97098839e803cdfba5d6c3ba7e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.5/ensemble-cli-0.9.5-linux-arm64.tar.gz"
      sha256 "6e07d001475942a48f7b89036682c085bd0da6111d859e0972caddc17367bf82"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.5/ensemble-cli-0.9.5-linux-x64.tar.gz"
      sha256 "5140301dab034049598a391d13099bce1261a7029ccbc8ddf0f1ce3590af2720"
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
