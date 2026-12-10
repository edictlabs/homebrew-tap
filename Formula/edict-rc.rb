# Written by scripts/edict-formula.sh in edictlabs/edict-cli for edict-v0.1.0-rc.2.
# Each release replaces this file; edits by hand do not last.
class EdictRc < Formula
  desc "Release candidate of the CLI that connects coding agents to Edict"
  homepage "https://edictlabs.ai"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edictlabs/edict-cli/releases/download/edict-v0.1.0-rc.2/edict_0.1.0-rc.2_darwin_arm64.tar.gz"
      sha256 "9efb76f137b0277a854a338c24c1708b9917ad862bdddfc1d785036f53e2a1e0"
    end
    on_intel do
      url "https://github.com/edictlabs/edict-cli/releases/download/edict-v0.1.0-rc.2/edict_0.1.0-rc.2_darwin_amd64.tar.gz"
      sha256 "a30db06e422315a1ae1f265e790ee70de2a9a5f545f3cd7290494a3b23059ec2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edictlabs/edict-cli/releases/download/edict-v0.1.0-rc.2/edict_0.1.0-rc.2_linux_arm64.tar.gz"
      sha256 "97529ac29ff14278cda5dccf366a873d0fbaa35bad602e1868e759d3987667e2"
    end
    on_intel do
      url "https://github.com/edictlabs/edict-cli/releases/download/edict-v0.1.0-rc.2/edict_0.1.0-rc.2_linux_amd64.tar.gz"
      sha256 "a44d4898801f3109d5b94e11d324f87ed9b3f31a6ce3c054b95e371cefcc96bc"
    end
  end

  conflicts_with "edict", because: "both install an `edict` binary"

  def install
    bin.install "edict"
  end

  test do
    assert_match "edict #{version} ", shell_output("#{bin}/edict version")
  end
end
