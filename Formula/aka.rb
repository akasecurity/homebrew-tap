class Aka < Formula
  desc "Local-first security control plane for AI coding agents"
  homepage "https://github.com/akasecurity/ai-tc"
  version "0.9.28"
  license "Apache-2.0"

  livecheck do
    url "https://raw.githubusercontent.com/akasecurity/ai-tc/bin-latest/cli/package.json"
    regex(/"version":\s*"(\d+(?:\.\d+)+)"/i)
    strategy :page_match
  end

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/akasecurity/ai-tc/releases/download/bin-v0.9.28/aka-0.9.28-darwin-arm64.tar.gz"
    sha256 "7b24e9315cb43b3fdfbf1fd7af60dfca5ddc39c967f87e7801efa1183ac1630c"
  end

  on_linux do
    on_arm do
      depends_on arch: :arm64
      url "https://github.com/akasecurity/ai-tc/releases/download/bin-v0.9.28/aka-0.9.28-linux-arm64.tar.gz"
      sha256 "e76346697b726813cd1e376b8a60c1f29fc6b9dbac9676b47975e4bca9c594f5"
    end
    on_intel do
      url "https://github.com/akasecurity/ai-tc/releases/download/bin-v0.9.28/aka-0.9.28-linux-x64.tar.gz"
      sha256 "7353d3ec2e35fcd54b284f7c2143833f8efece8d5891888b1dff26f58b56580c"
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
