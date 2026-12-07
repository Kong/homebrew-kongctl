class Kongctl < Formula
  desc "Developer CLI for Kong"
  homepage "https://github.com/Kong/kongctl"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/kong/kongctl"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "418bd18e4c579b566012dbfd601a07622b2a558cd05a5cf3cbb41b61dfdca3c0"
    sha256 cellar: :any_skip_relocation, sequoia:       "571c838230a0bbfc92e92ce61cb5db63aef0f2e82058575d06b68779eb091363"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f66e828b3a2a4359403e284a45dc1a99f223bf4291f0898a64872d331744d2b9"
  end

  on_macos do
    on_arm do
      url "https://github.com/Kong/kongctl/releases/download/v1.31.0/kongctl_darwin_arm64.zip"
      sha256 "58c6c47797bc5d4bfccc84eaa54b0a7fd7e20102d7a6b493fd9ed4388290a7e4"
    end
    on_intel do
      url "https://github.com/Kong/kongctl/releases/download/v1.31.0/kongctl_darwin_amd64.zip"
      sha256 "9768b8756c073a0d72991087d1eb264ec06a80ea29081197c85f47e2d3bd73dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kong/kongctl/releases/download/v1.31.0/kongctl_linux_arm64.zip"
      sha256 "c38537e18c5a4b52cb3af8b9d973f0405febeaf85a8ab58c9d61167da9bb5d72"
    end
    on_intel do
      url "https://github.com/Kong/kongctl/releases/download/v1.31.0/kongctl_linux_amd64.zip"
      sha256 "a028a217483629c76712fe4e9455f785143809e190f2a810748159325da31267"
    end
  end

  def install
    bin.install "kongctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kongctl version --full")
    assert_match "__kongctl_debug", shell_output("#{bin}/kongctl completion bash")
    assert_match "#compdef kongctl", shell_output("#{bin}/kongctl completion zsh")
  end
end
