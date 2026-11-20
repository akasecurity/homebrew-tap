class Aka < Formula
  desc "Local-first security control plane for AI coding agents"
  homepage "https://github.com/akasecurity/ai-tc"
  version "0.9.25"
  license "Apache-2.0"

  livecheck do
    url "https://raw.githubusercontent.com/akasecurity/ai-tc/bin-latest/cli/package.json"
    regex(/"version":\s*"(\d+(?:\.\d+)+)"/i)
    strategy :page_match
  end

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/akasecurity/ai-tc/releases/download/bin-v0.9.25/aka-0.9.25-darwin-arm64.tar.gz"
    sha256 "f431a3cb7b66961cffb003912c9495d623e75ed6de8924f37e17988d93e692f3"
  end

  on_linux do
    on_arm do
      depends_on arch: :arm64
      url "https://github.com/akasecurity/ai-tc/releases/download/bin-v0.9.25/aka-0.9.25-linux-arm64.tar.gz"
      sha256 "1b0b489764d906d3fdf0bb8ae4b37668b654d930c7f43a3a8cbd26670ba22b0c"
    end
    on_intel do
      url "https://github.com/akasecurity/ai-tc/releases/download/bin-v0.9.25/aka-0.9.25-linux-x64.tar.gz"
      sha256 "b8eb14c9627e882d52aa0e0874367dd822cd07d65a48772eda42b83b1bbec991"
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
