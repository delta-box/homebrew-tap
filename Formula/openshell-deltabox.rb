# SPDX-License-Identifier: Apache-2.0

class OpenshellDeltabox < Formula
  desc "macOS Seatbelt compute driver and isolation backend for OpenShell"
  homepage "https://github.com/delta-box/openshell-deltabox"
  url "https://github.com/delta-box/openshell-deltabox/releases/download/v0.1.0/openshell-deltabox-aarch64-apple-darwin.tar.gz"
  sha256 "62ac89f34812047c3b8a193e3a0c0e34431684a8f906c912dbfd061197387764"
  version "0.1.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "openshell-deltabox"
    bin.install "openshell-supervisor"
  end

  def caveats
    <<~EOS
      Activate the macOS Seatbelt backend with your local OpenShell gateway:
        openshell-deltabox install

      Then create a sandbox normally:
        openshell sandbox create -- /bin/zsh

      To restore your previous OpenShell driver:
        openshell-deltabox uninstall
    EOS
  end

  test do
    assert_match "openshell-deltabox", shell_output("#{bin}/openshell-deltabox --version")
  end
end
