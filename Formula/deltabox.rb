# Homebrew formula for the deltabox CLI. Installs the prebuilt binary from the
# GitHub release for the current platform; nothing is compiled on the user's
# machine, so `brew install` takes seconds and needs no Rust toolchain.
#
# This file is the source of truth. scripts/update-homebrew-formula.mjs
# rewrites the version, URLs, and checksums on every release, and the
# prebuilds workflow copies the result to Formula/deltabox.rb in the tap
# repository (delta-box/homebrew-tap), which is what `brew tap delta-box/tap`
# reads. Every URL and sha256 below is literal on purpose: Homebrew parses the
# version out of the URL (so there is no `version` line) and audits reject
# interpolation.
class Deltabox < Formula
  desc "Native sandbox runtime with diff, commit, and abort for AI coding agents"
  homepage "https://github.com/delta-box/deltabox-lite"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/delta-box/deltabox-lite/releases/download/v0.5.1/deltabox-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "b90734b77b29f53a9fcbea88bec6efc3704b2278291ecd5cb9984af12dc5aad1"
    end
    on_intel do
      url "https://github.com/delta-box/deltabox-lite/releases/download/v0.5.1/deltabox-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "b3fdbdc86be53b6b1482ebe763d3e7c8e969d668091c2d8afdaf1556dcd6ead2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/delta-box/deltabox-lite/releases/download/v0.5.1/deltabox-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de5cdf3132024846acfc0ffa3d4e3b58e569908dd12e31b94aa98d588bde41de"
    end
    on_intel do
      url "https://github.com/delta-box/deltabox-lite/releases/download/v0.5.1/deltabox-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ff63c42936c6f371c428ea8a9c0bdf97b9bf4e23e7428c6f577283ff47c0e86"
    end
  end

  def install
    bin.install "deltabox"
  end

  def caveats
    return unless OS.linux?

    <<~EOS
      CB-CoW filesystem modes need /dev/fuse and fusermount3 (or fusermount)
      on the host. Without them, deltabox falls back to copy-private unless
      a mode is required.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/deltabox --version")
  end
end
