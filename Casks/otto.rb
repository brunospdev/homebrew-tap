cask "otto" do
  version "1.1.0"
  sha256 "645706a4de7e7919592ecfe7aa7d1f4bb72ce5de2755b5756111f21568fbbe38"

  url "https://github.com/brunospdev/otto/releases/download/v#{version}/Otto.zip"
  name "Otto"
  desc "Lightweight native macOS menu bar utility to stop lingering background processes"
  homepage "https://github.com/brunospdev/otto"

  depends_on macos: :sonoma

  app "Otto.app"

  zap trash: [
    "~/Library/Preferences/io.github.brunospdev.otto.plist",
  ]

  caveats <<~EOS
    Otto is ad-hoc signed with Hardened Runtime (not Apple-notarized yet).
    If macOS Gatekeeper warns on first launch, right-click Otto.app -> Open, or run:
      xattr -dr com.apple.quarantine /Applications/Otto.app
  EOS
end
