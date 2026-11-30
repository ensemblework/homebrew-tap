class Ensemble < Formula
  desc "Ensemble CLI: run tasks assigned from ensemblework.com on your computer, and connect your editor to Ensemble over MCP."
  homepage "https://ensemblework.com/download"
  # Explicit: from the URLs Homebrew would read "64" (darwin-arm64), so upgrades never showed.
  # version_scheme 1 makes kegs installed as "64" count as outdated.
  version "0.9.10"
  version_scheme 1
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.10/ensemble-cli-0.9.10-darwin-arm64.tar.gz"
      sha256 "aabdba584caa7bc0fd5c7535ec4c8043984c8719a50c9ba170be4dba68fba172"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.10/ensemble-cli-0.9.10-darwin-x64.tar.gz"
      sha256 "5aeff524c45938c0760faaa4e0e40279e4994d1d29d4101816a6efae4453dcb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.10/ensemble-cli-0.9.10-linux-arm64.tar.gz"
      sha256 "fe51dcf9cb740c6e89c4573d767c922c6c2a43b0dc07e5c1ec33a42b42d149f5"
    end

    on_intel do
      url "https://github.com/ensemblework/ensemble/releases/download/cli-v0.9.10/ensemble-cli-0.9.10-linux-x64.tar.gz"
      sha256 "1994154bf537f9615918a4607ee48309f90fba26c1c3d84f2e24d1203cead308"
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
