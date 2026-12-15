class OpenideaCode < Formula
  desc "OpenIDEA search, code insight and refactoring tools from a shell"
  homepage "https://github.com/spullara/openidea"
  version "0.1.8"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.8/openidea-code-macos-aarch64.tar.gz"
    sha256 "8b8100a747b03f231cc6cf6f14d883f90302471a45a814c56ea78238a817941e"
  end

  on_linux do
    on_arm do
      url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.8/openidea-code-linux-aarch64.tar.gz"
      sha256 "a40b8fa5873079c3d2774d3697f4878eed92488b60b6ad5c103afabaefa1cea2"
    end
    on_intel do
      url "https://github.com/spullara/openidea/releases/download/code-cli-v0.1.8/openidea-code-linux-x86_64.tar.gz"
      sha256 "8467d5d46b61519e7f25adf04c8c88e913c762f51595bf50bec4d0bde088ae08"
    end
  end

  def install
    bin.install "openidea-code"
  end

  test do
    assert_match "openidea-code", shell_output("#{bin}/openidea-code --version")
  end
end
