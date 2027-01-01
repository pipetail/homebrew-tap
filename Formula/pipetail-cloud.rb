class PipetailCloud < Formula
  desc "Command-line client and MCP server for pipetail.cloud"
  homepage "https://pipetail.cloud"
  url "https://github.com/pipetail/homebrew-tap/releases/download/v0.1.70/pipetail-cloud.mjs"
  version "0.1.70"
  sha256 "80dd60a1cd449b01edaecc3db3c06262be478fe6bdb22bad2c66db4e910db5d3"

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
