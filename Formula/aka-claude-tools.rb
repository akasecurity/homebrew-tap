class AkaClaudeTools < Formula
  desc "Security defaults for Claude Code: locked credentials, guarded egress"
  homepage "https://akasecurity.io"
  url "https://github.com/akasecurity/aka-claude-tools/archive/refs/tags/v0.7.3.tar.gz"
  sha256 "3f4f6f077133a0cd6ac993ff482032254be1a2670de79371d53bcc51d81ff185"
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
