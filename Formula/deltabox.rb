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
      url "https://github.com/delta-box/deltabox-lite/releases/download/v0.4.4/deltabox-0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "16cd65db8f403c31047d18dd80537ac71625630b6f0975c32c093a6856da28fa"
    end
    on_intel do
      url "https://github.com/delta-box/deltabox-lite/releases/download/v0.4.4/deltabox-0.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "5ac471ab921678d97ad5f794991472f327778910d7979bcc8d5bf1d19377760e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/delta-box/deltabox-lite/releases/download/v0.4.4/deltabox-0.4.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa78d72718f9a2429cd735cbe46f86be769f70b2825e995432f3ebfb1b0e0b80"
    end
    on_intel do
      url "https://github.com/delta-box/deltabox-lite/releases/download/v0.4.4/deltabox-0.4.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e12563f7ebb6d0d2b1393d5ba858cd4d906c94b6351e886c8a46efddba9ea29"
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
