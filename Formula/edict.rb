# Formula for edict-v1.0.0, written by the release bot from its SHA256SUMS.
# Each release replaces this file; edits by hand do not last.
class Edict < Formula
  desc "Connect coding agents to Edict without giving them cloud credentials"
  homepage "https://edictlabs.ai"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edictlabs/edict-cli/releases/download/edict-v1.0.0/edict_1.0.0_darwin_arm64.tar.gz"
      sha256 "3eb8d87b8a9de1bb043bf2da45b3a5a36ccd11411e1da8fa00d602aeb1a44bbb"
    end
    on_intel do
      url "https://github.com/edictlabs/edict-cli/releases/download/edict-v1.0.0/edict_1.0.0_darwin_amd64.tar.gz"
      sha256 "7445c71881d597d8eaef5e3593f11207467cdfcc93843e7c5855b522bdb83c3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/edictlabs/edict-cli/releases/download/edict-v1.0.0/edict_1.0.0_linux_arm64.tar.gz"
      sha256 "318ca54a0af30f096857b5ed5eee615921e953723e9431ca19d323f513688295"
    end
    on_intel do
      url "https://github.com/edictlabs/edict-cli/releases/download/edict-v1.0.0/edict_1.0.0_linux_amd64.tar.gz"
      sha256 "444adec5d09913e530a56c60454348c0fee0b117c38280337af0cd27aa028a03"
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
