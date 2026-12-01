class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.14"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.14/ensemble-cli-0.9.14-darwin-arm64.tar.gz"
      sha256 "f7332bf0c1cad15cba13ea4061ba1f712fd7a855c54a443337123f50904e1510"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.14/ensemble-cli-0.9.14-darwin-x64.tar.gz"
      sha256 "9f864c991f0213f304d57da2da1888d4771d71652dd38c3efe763fbe020c66b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.14/ensemble-cli-0.9.14-linux-arm64.tar.gz"
      sha256 "5739b04418522b4c247dd6c7b679a0c766b422305e9acba25027428519b9c103"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.14/ensemble-cli-0.9.14-linux-x64.tar.gz"
      sha256 "8e69f5eb39deb56b10e5fe1ef33fb77493876189b013eabdc18b0168e4d709fb"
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
