cask "lesewerk" do
  version "0.2.0"
  sha256 "60628b7b3240d49d2fffed6aef5c0ee2dd43eab1eb2357796683e237e2f62feb"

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
