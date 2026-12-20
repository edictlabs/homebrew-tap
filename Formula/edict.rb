# Formula for edict-v1.1.0, written by the release bot from its SHA256SUMS.
# Each release replaces this file; edits by hand do not last.
class Edict < Formula
  desc "Connect coding agents to Edict without giving them cloud credentials"
  homepage "https://edictlabs.ai"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edictlabs/edict-cli/releases/download/edict-v1.1.0/edict_1.1.0_darwin_arm64.tar.gz"
      sha256 "eada01fa607524310680a8a030aa4c1db7275e0aca5b6ac51d11650a1cd846aa"
    end
    on_intel do
      url "https://github.com/edictlabs/edict-cli/releases/download/edict-v1.1.0/edict_1.1.0_darwin_amd64.tar.gz"
      sha256 "04017155e56c223c334c999d9aae34deb98c69596a424c11aec63e867573e896"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edictlabs/edict-cli/releases/download/edict-v1.1.0/edict_1.1.0_linux_arm64.tar.gz"
      sha256 "dc44620f77841618f3cce83c53e2c11c3737cf676295c6be5a29522a8de572ac"
    end
    on_intel do
      url "https://github.com/edictlabs/edict-cli/releases/download/edict-v1.1.0/edict_1.1.0_linux_amd64.tar.gz"
      sha256 "d9f3fd15823e1a64f0a1f44979f27277473ff9681f5faa37ec0ec45886e65bb3"
    end
  end

  conflicts_with "edict-rc", because: "both install an `edict` binary"

  def install
    bin.install "edict"
  end

  test do
    assert_match "edict #{version} ", shell_output("#{bin}/edict version")
  end
end
