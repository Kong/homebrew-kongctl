class Kongctl < Formula
  desc "Developer CLI for Kong"
  homepage "https://github.com/Kong/kongctl"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/kong/kongctl"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "a1cac9b7c0b67be1411178b190032315edeeec7d0d01ee7ca29a5d192acef33b"
    sha256 cellar: :any_skip_relocation, sequoia:       "a77f703cc10f224364b8c04c85bd62703c174fce8d33d98b703819bb11537a9c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4c5e3cc49bf55921fd89bb56a742c7f0fa956a8c152c9ae23e5920da5685fbc6"
  end

  on_macos do
    on_arm do
      url "https://github.com/Kong/kongctl/releases/download/v1.30.0/kongctl_darwin_arm64.zip"
      sha256 "e36218ab3f63850a558ad3cd0a07e09c5352b5c7d199ed84696f6d9afc1d751c"
    end
    on_intel do
      url "https://github.com/Kong/kongctl/releases/download/v1.30.0/kongctl_darwin_amd64.zip"
      sha256 "71cc162c5d8ba5ae5beb4ade0aa3e034de03d4b13ec09531c51c572b6580d2af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kong/kongctl/releases/download/v1.30.0/kongctl_linux_arm64.zip"
      sha256 "d6d01f4d60eb3723d3000a0cbd13c8810e1245fe3d758d0b8009f797c91f045c"
    end
    on_intel do
      url "https://github.com/Kong/kongctl/releases/download/v1.30.0/kongctl_linux_amd64.zip"
      sha256 "ddee60da168dec6c87fa51b9f2b5d0e89fcab26c50fdb9a71d76be9d96ec015d"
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
