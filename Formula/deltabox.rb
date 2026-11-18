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
      url "https://github.com/delta-box/deltabox-lite/releases/download/v0.4.3/deltabox-0.4.3-aarch64-apple-darwin.tar.gz"
      sha256 "e78fa0ae3bc32906ac6121e6382109c55f8278654e9c71213c914b7fb8cfb4f8"
    end
    on_intel do
      url "https://github.com/delta-box/deltabox-lite/releases/download/v0.4.3/deltabox-0.4.3-x86_64-apple-darwin.tar.gz"
      sha256 "2ec2fda0589de3b5d94a9f8edbe2cc4feb172f97ece810292ebb78036534f8cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/delta-box/deltabox-lite/releases/download/v0.4.3/deltabox-0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b5bfabf73ea5497a2ddc1679d49e1c8ca97e8bb13674da66fa4b92f9232d9565"
    end
    on_intel do
      url "https://github.com/delta-box/deltabox-lite/releases/download/v0.4.3/deltabox-0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b6e6b80e5617c0368b47a39450c69711c42e8aedcafd42c8d4ccf772d7245346"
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
