class AkaClaudeTools < Formula
  desc "Security defaults for Claude Code: locked credentials, guarded egress"
  homepage "https://akasecurity.io"
  url "https://github.com/akasecurity/aka-claude-tools/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "628322fad0de95746162cfd9512e842d963c7c8d7de147396bc19c696055ed85"
  license "MIT"

  depends_on "bun"
  depends_on "jq"

  def install
    libexec.install Dir["*"]
    (bin/"aka-claude-tools").write <<~BASH
      #!/usr/bin/env bash
      exec "#{libexec}/install.sh" "$@"
    BASH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aka-claude-tools --version")
  end
end
