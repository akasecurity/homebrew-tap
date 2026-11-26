class Aka < Formula
  desc "Local-first security control plane for AI coding agents"
  homepage "https://github.com/akasecurity/ai-tc"
  version "0.9.26"
  license "Apache-2.0"

  livecheck do
    url "https://raw.githubusercontent.com/akasecurity/ai-tc/bin-latest/cli/package.json"
    regex(/"version":\s*"(\d+(?:\.\d+)+)"/i)
    strategy :page_match
  end

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/akasecurity/ai-tc/releases/download/bin-v0.9.26/aka-0.9.26-darwin-arm64.tar.gz"
    sha256 "2e3719a9eb622ac2dcee41f433f7e6feb60600f2a9b31e7a66cef0e84731e8e8"
  end

  on_linux do
    on_arm do
      depends_on arch: :arm64
      url "https://github.com/akasecurity/ai-tc/releases/download/bin-v0.9.26/aka-0.9.26-linux-arm64.tar.gz"
      sha256 "4a9c6b58133fed0f4ff88f52805a83edc60c2b9af86e008a29d462c9b44e8d4e"
    end
    on_intel do
      url "https://github.com/akasecurity/ai-tc/releases/download/bin-v0.9.26/aka-0.9.26-linux-x64.tar.gz"
      sha256 "064354ab74ae8999d81fa93d6deb1e0bb5d51cfe6ee7a7fef7de612be06dfa22"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"aka"
  end

  def caveats
    <<~EOS
      Run `aka init` to create the local store under ~/.aka.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aka --version")
  end
end
