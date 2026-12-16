class OpenideaCode < Formula
  desc "OpenIDEA search, code insight and refactoring tools from a shell"
  homepage "https://github.com/spullara/openidea"
  version "0.1.12"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.12/openidea-code-macos-aarch64.tar.gz"
    sha256 "55d2f06c9f433efa2eb53dc2e756bb51ab77ddd4e80c9261a3593b1471fc04cd"
  end

  on_linux do
    on_arm do
      url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.12/openidea-code-linux-aarch64.tar.gz"
      sha256 "f9caa43384ea8e6138a49b809ce383cf904fa438366ef4c695f3bcfd2343048c"
    end
    on_intel do
      url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.12/openidea-code-linux-x86_64.tar.gz"
      sha256 "df0a278912628fed79aeddadada9b949b0c046481efcad4d5ef1e0b56707b53a"
    end
  end

  def install
    bin.install "openidea-code"
  end

  test do
    assert_match "openidea-code", shell_output("#{bin}/openidea-code --version")
  end
end
