class Aka < Formula
  desc "Local-first security control plane for AI coding agents"
  homepage "https://github.com/akasecurity/ai-tc"
  version "0.9.27"
  license "Apache-2.0"

  livecheck do
    url "https://raw.githubusercontent.com/akasecurity/ai-tc/bin-latest/cli/package.json"
    regex(/"version":\s*"(\d+(?:\.\d+)+)"/i)
    strategy :page_match
  end

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/akasecurity/ai-tc/releases/download/bin-v0.9.27/aka-0.9.27-darwin-arm64.tar.gz"
    sha256 "ebd8b27eb6076f74f32c612707ae521a5043792fd75afda2d1618abd5488d612"
  end

  on_linux do
    on_arm do
      depends_on arch: :arm64
      url "https://github.com/akasecurity/ai-tc/releases/download/bin-v0.9.27/aka-0.9.27-linux-arm64.tar.gz"
      sha256 "86e07a6eed62827bf4e71b8a79fece5d33fa712b39a27562e842e3b55830f25a"
    end
    on_intel do
      url "https://github.com/akasecurity/ai-tc/releases/download/bin-v0.9.27/aka-0.9.27-linux-x64.tar.gz"
      sha256 "2908a509f1a438db89a5148746e9916dd53bcd6c4d8d5502f94e402c609ad9d9"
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
