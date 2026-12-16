class OpenideaCode < Formula
  desc "OpenIDEA search, code insight and refactoring tools from a shell"
  homepage "https://github.com/spullara/openidea"
  version "0.1.11"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.11/openidea-code-macos-aarch64.tar.gz"
    sha256 "1067130484e81c25aaf69a77ee4437337238fe81bf70f015fa2f539d233a50d5"
  end

  on_linux do
    on_arm do
      url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.11/openidea-code-linux-aarch64.tar.gz"
      sha256 "88c241668014a72521443f7706555e5fe81869621a0494c95a7056263d30503b"
    end
    on_intel do
      url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.11/openidea-code-linux-x86_64.tar.gz"
      sha256 "bce15fc1b9bf32aca15b3ee6d5b71ec4ce9706f5730b9e064cd0965d15059e09"
    end
  end

  def install
    bin.install "openidea-code"
  end

  test do
    assert_match "openidea-code", shell_output("#{bin}/openidea-code --version")
  end
end
