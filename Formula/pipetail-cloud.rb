class PipetailCloud < Formula
  desc "Command-line client and MCP server for pipetail.cloud"
  homepage "https://pipetail.cloud"
  url "https://github.com/pipetail/homebrew-tap/releases/download/v0.1.67/pipetail-cloud.mjs"
  version "0.1.67"
  sha256 "5eb9cfc40b426c79744a654f118a0100c6c75a4716f67bfd906ac5230cd1af18"

  depends_on "node"

  def install
    libexec.install "pipetail-cloud.mjs"
    (bin/"pipetail-cloud").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("node")}/node" "#{libexec}/pipetail-cloud.mjs" "$@"
    SH
  end

  test do
    assert_match "Usage: pipetail-cloud", shell_output("#{bin}/pipetail-cloud --help")
  end
end
