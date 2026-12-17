class Kongctl < Formula
  desc "Developer CLI for Kong"
  homepage "https://github.com/Kong/kongctl"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/kong/kongctl"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2509c361050ac008ffec2b1bb0a5e1cdfa06195b1eec7f1bafb6c1ca7bbcc565"
    sha256 cellar: :any_skip_relocation, sequoia:       "c0f2ecc7e0e549649094c732630dd341f28858fac5ba7543e2c8b47c7fb59a31"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7e58356f78716f26917f50f92a4baba55dafe1d42799fb5e2ebf0db2ba09f445"
  end

  on_macos do
    on_arm do
      url "https://github.com/Kong/kongctl/releases/download/v1.33.0/kongctl_darwin_arm64.zip"
      sha256 "e15d50f0825bce27195bbec9c07c15a53fcd76e6f794fec2bc753fde58990b1d"
    end
    on_intel do
      url "https://github.com/Kong/kongctl/releases/download/v1.33.0/kongctl_darwin_amd64.zip"
      sha256 "6e105a67b2038d8ade2cec2016df14b9207d0c1ba44990286f76042ce0bbee36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kong/kongctl/releases/download/v1.33.0/kongctl_linux_arm64.zip"
      sha256 "9037083c44af34d3018f05eb3150b034f86ef946fa2a23ef0c7267a746896f5d"
    end
    on_intel do
      url "https://github.com/Kong/kongctl/releases/download/v1.33.0/kongctl_linux_amd64.zip"
      sha256 "09f1d8b0d9bed4db73804eb0ae99350f53fe3e70364e7827be1dc1cdd6260593"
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
