cask "axolotl-launcher" do
  version "1.11.6"
  sha256 "e6b577abe134791d6a3d0edf8d8d426c67216a7dfd6f7467e469b23e7362d4a1"

  url "https://github.com/Axolotl-Launcher/Axolotl/releases/download/v#{version}/Axolotl.Launcher_#{version}_universal.dmg"
  name "Axolotl Launcher"
  desc "Free and open-source Minecraft launcher"
  homepage "https://github.com/Axolotl-Launcher/Axolotl"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  # v1.10.1 declares 10.13 (Intel) / 11.0 (ARM); an explicit minimum is redundant.
  depends_on :macos

  app "Axolotl Launcher.app"
end
