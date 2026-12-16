class OpenideaCode < Formula
  desc "OpenIDEA search, code insight and refactoring tools from a shell"
  homepage "https://github.com/spullara/openidea"
  version "0.1.10"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.10/openidea-code-macos-aarch64.tar.gz"
    sha256 "b473a1040d7a6ac6edd3438a044cb8190e7717a8d45809dd45724904692315b5"
  end

  on_linux do
    on_arm do
      url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.10/openidea-code-linux-aarch64.tar.gz"
      sha256 "6ce8f14e298bf50f1bd1fd61fb3d710729fca98562d1bf50fcb6aa60228e9b82"
    end
    on_intel do
      url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.10/openidea-code-linux-x86_64.tar.gz"
      sha256 "599334b6f644c7da89b72311b44709825ce67b86297d06df59c42a1f9c0b9396"
    end
  end

  def install
    bin.install "openidea-code"
  end

  test do
    assert_match "openidea-code", shell_output("#{bin}/openidea-code --version")
  end
end
