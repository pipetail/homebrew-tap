class PipetailCloud < Formula
  desc "Command-line client and MCP server for pipetail.cloud"
  homepage "https://pipetail.cloud"
  url "https://github.com/pipetail/homebrew-tap/releases/download/v0.1.68/pipetail-cloud.mjs"
  version "0.1.68"
  sha256 "0f89ec9cf524ab68900e61b4163578cbab035676f3d5683d484190d4f8f617ea"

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
