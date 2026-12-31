# Written by scripts/publish-homebrew-formula.sh in altrace-ai/rashomon at each
# stable release. An edit made here is overwritten by the next one.
class Rashomon < Formula
  desc "Zero-network 10-lang blast-radius graph, AutoSteer & Zero-Day Harness X-Ray"
  homepage "https://github.com/altrace-ai/rashomon"
  version "2.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.3.0/rashomon_2.3.0_darwin_arm64.tar.gz"
      sha256 "1fd0bd35b0da3ea59de95021ab3d07722d881aed650822bcb7ab4a2d80138580"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.3.0/rashomon_2.3.0_darwin_amd64.tar.gz"
      sha256 "c5256cf761735ad255d12b362358dfe288610c0826f0d2247fb18a4e90b47bc8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.3.0/rashomon_2.3.0_linux_arm64.tar.gz"
      sha256 "c01087b49969f256cb374ef1c6ef2bbde8c710b3d53929d48644cfe9348f0aa2"
    end
    on_intel do
      url "https://github.com/altrace-ai/rashomon/releases/download/v2.3.0/rashomon_2.3.0_linux_amd64.tar.gz"
      sha256 "fb392eaddbbbeea2982cf434b3d3c4618d0c1616526deb74129d42bb3af1fe3d"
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
