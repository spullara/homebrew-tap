class OpenideaCode < Formula
  desc "OpenIDEA search, code insight and refactoring tools from a shell"
  homepage "https://github.com/spullara/openidea"
  version "0.1.9"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.9/openidea-code-macos-aarch64.tar.gz"
    sha256 "660b4e07b73a46968aa3e529751d0beef94eb3c4ba4b81cac521fcf76df09397"
  end

  on_linux do
    on_arm do
      url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.9/openidea-code-linux-aarch64.tar.gz"
      sha256 "2b3c6e5c117c27a1454f942b9101a2f57724fe53b7f318ca2737fd5e8b6e3d86"
    end
    on_intel do
      url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.9/openidea-code-linux-x86_64.tar.gz"
      sha256 "4f2a0eb815552699bf83dfd6f3b83e66aa8bd3215707481c58f9f338ee40d300"
    end
  end

  def install
    bin.install "openidea-code"
  end

  test do
    assert_match "openidea-code", shell_output("#{bin}/openidea-code --version")
  end
end
