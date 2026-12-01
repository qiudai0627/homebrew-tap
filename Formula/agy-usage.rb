class AgyUsage < Formula
  desc "Zero-dependency local quota & token usage monitor for Google Antigravity"
  homepage "https://github.com/qiudai0627/agy-usage"
  url "https://github.com/qiudai0627/agy-usage/releases/download/v1.5.4/agy-usage-release.zip"
  version "1.5.4"
  sha256 "a5d03a88bad1c42772a23233ec3cefc6fad9551e391d3afc223d0e46f47e8c3e"
  license "MIT"

  def install
    libexec.install Dir["*"]
    (bin/"agy-usage").write <<~EOS
      #!/usr/bin/env bash
      exec python3 "#{opt_libexec}/src/cli.py" "$@"
    EOS
  end

  def caveats
    <<~EOS
      To wire or refresh Antigravity /statusline + macOS floating pill + local dashboard in one step
      (both on first install and after `brew upgrade agy-usage`):
        agy-usage sync
      Or run CLI commands directly:
        agy-usage
        agy-usage watch
        agy-usage daemon start
    EOS
  end

  test do
    assert_match "Antigravity", shell_output("#{bin}/agy-usage --help")
  end
end
