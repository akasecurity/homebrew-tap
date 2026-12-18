class Oupdate < Formula
  desc "Reviews each package update before it lands, then applies it"
  homepage "https://github.com/akasecurity/oUpdate"
  url "https://github.com/akasecurity/oUpdate/archive/refs/tags/v0.2.29.tar.gz"
  sha256 "89e0cf1ccab51c9915eb92dcee95ffb973802339687d4b653e5ee9998d3261be"
  license "MIT"

  depends_on "bun"

  def install
    libexec.install Dir["*"]
    (bin/"oupdate").write <<~BASH
      #!/usr/bin/env bash
      exec "#{Formula["bun"].opt_bin}/bun" "#{libexec}/src/cli.ts" "$@"
    BASH
  end

  def caveats
    <<~EOS
      Run `oupdate setup` once to choose a reviewing model and where its key is kept.
      Then `oupdate host --apply --dry-run` shows what a run would do and changes nothing.
    EOS
  end

  test do
    assert_match "usage: oupdate", shell_output("#{bin}/oupdate 2>&1", 2)
    assert_match "openai", shell_output("#{bin}/oupdate setup --list")
  end
end
