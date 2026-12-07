# Homebrew cask for Oxmux (filled in by apps/macos/scripts/release.sh).
cask "oxmux" do
  version "0.1.0"
  sha256 "a072c058b91aba3534391f7ddbfba696a1824cb305c0977dd28eaaa8629ed342"

  url "https://oxmux.pages.dev/download/#{version}/Oxmux-#{version}.zip"
  name "Oxmux"
  desc "Terminal for AI coding agents, with sessions that outlive the app"
  homepage "https://oxmux.pages.dev"

  # It updates itself (Sparkle): brew leaves that to it.
  auto_updates true
  depends_on macos: ">= :sonoma"
  # Built for Apple silicon only.
  depends_on arch: :arm64

  app "Oxmux.app"
  # All three: oxmux finds oxmuxd (and it oxmux-shim) beside itself.
  binary "#{appdir}/Oxmux.app/Contents/Helpers/oxmux"
  binary "#{appdir}/Oxmux.app/Contents/Helpers/oxmuxd"
  binary "#{appdir}/Oxmux.app/Contents/Helpers/oxmux-shim"

  uninstall quit:      "dev.oxmux.app",
            launchctl: "dev.oxmux.oxmuxd"

  zap trash: [
    "~/.oxmux",
    "~/Library/Application Support/Oxmux",
    "~/Library/Preferences/dev.oxmux.app.plist",
  ]
end
