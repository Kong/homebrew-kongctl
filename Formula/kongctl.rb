class Kongctl < Formula
  desc "Developer CLI for Kong"
  homepage "https://github.com/Kong/kongctl"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/kong/kongctl"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "aaaeb9dc89f33a5bb2a67ca63368323041dd96bccc9f4b84447219a779945e12"
    sha256 cellar: :any_skip_relocation, sequoia:       "daae196572405d94ef993e218c1eb2cd00be284f4eb51031bdf5825f443864f7"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "369f72825233e20e840572635f97f858f8876542d78334c2f792e8dabc219b27"
  end

  on_macos do
    on_arm do
      url "https://github.com/Kong/kongctl/releases/download/v1.32.0/kongctl_darwin_arm64.zip"
      sha256 "0034ef573239931d9e3ba6ff2320c07a439b103b9059ce8a81173a1434967c1b"
    end
    on_intel do
      url "https://github.com/Kong/kongctl/releases/download/v1.32.0/kongctl_darwin_amd64.zip"
      sha256 "63d461d31757b0a6d65a6de9db1620babc506f84ff2fb2fe73b4bd0ffd984685"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kong/kongctl/releases/download/v1.32.0/kongctl_linux_arm64.zip"
      sha256 "57942ab890b784a2f600cb3432ac819bf967b9da487e8b9c334498c4f6c43c74"
    end
    on_intel do
      url "https://github.com/Kong/kongctl/releases/download/v1.32.0/kongctl_linux_amd64.zip"
      sha256 "bf56dee498dbac4ef1c532a94fbc7dd86320f058abc24ecbcea5975bd2ff07ba"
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
