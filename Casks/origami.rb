cask "origami" do
  version "0.13.1"
  sha256 "8c4d486254f95a7449a67a680044cfff07a712f3b455df84b817fe8fca0e970a"

  url "https://github.com/irixfans/origami/releases/download/v#{version}/origami-#{version}-macos-universal.zip"
  name "Origami"
  desc "Emulator for SGI MIPS workstations and servers, built on QEMU"
  homepage "https://origami.irix.fans/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Origami.app"

  # The old fans.irix.origami paths stay for upgraders on case-sensitive volumes.
  # Leaves ~/Library/Application Support/Origami alone: it holds users' machines and disks.
  zap trash: [
    "~/Library/Caches/fans.irix.Origami",
    "~/Library/Caches/fans.irix.origami",
    "~/Library/Preferences/fans.irix.Origami.plist",
    "~/Library/Preferences/fans.irix.origami.plist",
    "~/Library/Saved Application State/fans.irix.Origami.savedState",
    "~/Library/Saved Application State/fans.irix.origami.savedState",
  ]
end
