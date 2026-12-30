# Written by scripts/publish-homebrew-formula.sh in altrace-ai/rashomon at each
# stable release. An edit made here is overwritten by the next one.
class Rashomon < Formula
  desc "Zero-network 9-lang blast-radius graph, AutoSteer & Zero-Day Harness X-Ray"
  homepage "https://github.com/altrace-ai/rashomon"
  version "2.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.1.0/rashomon_2.1.0_darwin_arm64.tar.gz"
      sha256 "f8c740fd04ef9cfc2fb4237b4dbaf443744814f06b0a9d17215560c304e78c54"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.1.0/rashomon_2.1.0_darwin_amd64.tar.gz"
      sha256 "dc8c00a8aeec20976b27518f7d1df8024661290a104fed7daf30a80d9f92bb98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.1.0/rashomon_2.1.0_linux_arm64.tar.gz"
      sha256 "983ce4e76369585bb66c4d1a12b6bb473cb5a0d69b4ab3e3078a70e4d45f0456"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.1.0/rashomon_2.1.0_linux_amd64.tar.gz"
      sha256 "a2280ca31895c90ac394bd6536394622d9c2a2fa9697ad966d4e5c9149e3a480"
    end
  end

  def install
    bin.install "rashomon"
    bin.install "pgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rashomon --version")
    assert_match "pgraph sync", shell_output("#{bin}/pgraph -h 2>&1")
  end
end
