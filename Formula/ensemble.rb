class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.12"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.12/ensemble-cli-0.9.12-darwin-arm64.tar.gz"
      sha256 "86b70efd8a894047ef27b625137e3618cff776bfff2b8e891eb46d74af8b08de"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.12/ensemble-cli-0.9.12-darwin-x64.tar.gz"
      sha256 "e05196c3f4def21d65fdba1eaf01432cbad3936914b728f075310efe036f718e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.12/ensemble-cli-0.9.12-linux-arm64.tar.gz"
      sha256 "1b9c9440f1e353cb6977eb42f99b4f535a7d2a380ea0ac4ff5c1cb0fe7ab2c91"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.12/ensemble-cli-0.9.12-linux-x64.tar.gz"
      sha256 "e2dfb1e8a0b3d6d34a4034c1b6d2d95504132a18405e6c21066334671f91d66f"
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
