class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.13"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.13/ensemble-cli-0.9.13-darwin-arm64.tar.gz"
      sha256 "9f74f4685be266e7731acd585547575fe6b5a51995407d79c6c6b394e23e3bea"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.13/ensemble-cli-0.9.13-darwin-x64.tar.gz"
      sha256 "c95e6a06ef5539947614a51ce92b13c9655747d8afbdc79a18dc57c66b226037"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.13/ensemble-cli-0.9.13-linux-arm64.tar.gz"
      sha256 "59f8615fb02a91ef126910051fc39009b990fe07b85a473652a18b7561a7b32b"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.13/ensemble-cli-0.9.13-linux-x64.tar.gz"
      sha256 "15dcf5492cdf2d2ec0078f46a4773881dc8b64d393ad1509d041b43fc11761e2"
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
