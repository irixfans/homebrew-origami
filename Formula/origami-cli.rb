class OrigamiCli < Formula
  desc "Command-line emulator for SGI MIPS workstations and servers, built on QEMU"
  homepage "https://origami.irix.fans/"
  url "https://github.com/irixfans/origami/releases/download/v0.12.0/origami-cli-0.12.0-macos-universal.tar.gz"
  sha256 "b12a8e8e1dd77ab9369646d18b518dc5ca731b546f6b37036985fe23a7df6b68"
  license all_of: ["BSD-3-Clause", "GPL-2.0-only"]

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  def install
    # The archive is a prefix: bin/, libexec/origami (QEMU) and share/origami.
    # origami finds QEMU relative to its own real path, so keep the tree
    # together and put exec scripts on the PATH.
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/origami"
    bin.write_exec_script libexec/"bin/instigator" if (libexec/"bin/instigator").exist?
  end

  test do
    assert_match "Origami #{version}", shell_output("#{bin}/origami --version")
  end
end
