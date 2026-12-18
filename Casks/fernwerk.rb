cask "fernwerk" do
  version "0.1.0"
  sha256 "d0eccec6ded3e611ae4d3520ca28112b2f89da2460b99b1ec0bd1e4849ea7333"

  url "https://github.com/thomas-schreck/fernwerk/releases/download/v#{version}/Fernwerk-#{version}.zip"
  name "Fernwerk"
  desc "Remote folders over SFTP in the Finder"
  homepage "https://github.com/thomas-schreck/fernwerk"

  # Fernwerk updates itself with Sparkle.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Fernwerk.app"
  binary "#{appdir}/Fernwerk.app/Contents/Helpers/fernwerk"

  uninstall launchctl: "de.schreck-thomas.fernwerk.daemon",
            quit:      "de.schreck-thomas.fernwerk"

  # The config (mounts) and the daemon's and extension's state.
  zap trash: [
    "~/.config/fernwerk",
    "~/Library/Application Support/fernwerk",
    "~/Library/Containers/de.schreck-thomas.fernwerk.provider",
    "~/Library/Group Containers/BZ2FAUGS9B.de.schreck-thomas.fernwerk",
  ]

  caveats <<~EOS
    Before uninstalling, remove the mounts from ~/.config/fernwerk/settings.json
    and run "fernwerk reload": macOS then keeps files that were not uploaded yet
    instead of deleting them with the Finder locations.
  EOS
end
