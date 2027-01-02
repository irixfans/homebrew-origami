cask "origami" do
  version "0.13.3"
  sha256 "d0eb6b4c8c37caf1bc302266f4485f25adf48ba3eaaa56575f723c69e0b76b21"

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
