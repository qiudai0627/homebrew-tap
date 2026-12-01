class AgyUsage < Formula
  desc "Zero-dependency local quota & token usage monitor for Google Antigravity"
  homepage "https://github.com/qiudai0627/agy-usage"
  url "https://github.com/qiudai0627/agy-usage/releases/download/v1.5.5/agy-usage-release.zip"
  version "1.5.5"
  sha256 "2b66a8d48a5538475fefb3f35aa97b0004c0b23c44a50735d257e1ce2cbf4fef"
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