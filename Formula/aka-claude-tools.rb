class AkaClaudeTools < Formula
  desc "Security defaults for Claude Code: locked credentials, guarded egress"
  homepage "https://akasecurity.io"
  url "https://github.com/akasecurity/aka-claude-tools/archive/refs/tags/v0.7.4.tar.gz"
  sha256 "f36e27111bcbc66abc1e35205143290da45eca946c3620a13dd9d0b8572433d7"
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
