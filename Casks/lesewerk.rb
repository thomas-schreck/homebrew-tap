cask "lesewerk" do
  version "0.3.1"
  sha256 "336481e6e5b3b03b9f109e3bf3be4e89ed7cf3b4a36bc72bdfc3e0ff7fbd7df4"

  url "https://github.com/thomas-schreck/lesewerk/releases/download/v#{version}/lesewerk-#{version}.zip"
  name "lesewerk"
  desc "Markdown viewer with dark mode and Vim keys"
  homepage "https://github.com/thomas-schreck/lesewerk"

  # lesewerk updates itself with Sparkle.
  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "lesewerk.app"

  # lesewerk is sandboxed: its settings and folder grants live in these
  # containers.
  zap trash: [
    "~/Library/Containers/de.schreck-thomas.lesewerk",
    "~/Library/Containers/de.schreck-thomas.lesewerk.ImageDecoder",
    "~/Library/Containers/de.schreck-thomas.lesewerk.ImageFetcher",
    "~/Library/Containers/de.schreck-thomas.lesewerk.QuickLook",
  ]
end
