class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.3"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.3/ensemble-cli-0.9.3-darwin-arm64.tar.gz"
      sha256 "382ac5cccef6a77f523be90fef01dba666016e80f2436c53422c8dd02bb70eec"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.3/ensemble-cli-0.9.3-darwin-x64.tar.gz"
      sha256 "442c148ccfb686a5ef388ce3062311861bee98b54546f723cdcca3c6f2fb900d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.3/ensemble-cli-0.9.3-linux-arm64.tar.gz"
      sha256 "b098e9f8031ff0aa928f85d17c88f54903b56ad46a1ea1f48adcbb1d2a96a55b"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.3/ensemble-cli-0.9.3-linux-x64.tar.gz"
      sha256 "de0072e945c3bca256e96473c833ff98621d973ef9af8296b1a6398db833ec33"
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
