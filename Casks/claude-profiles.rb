cask "claude-profiles" do
  version "0.3.0"
  sha256 "948f0dfeadb0194a45090d8324053e828233aed782cc83fdeb0d0898b8ef7d4f"

  url "https://github.com/maycuatroi1/claude-profiles/releases/download/v#{version}/Claude-Profiles-#{version}.zip"
  name "Claude Profiles"
  desc "Run Claude Desktop under several accounts and switch between them"
  homepage "https://github.com/maycuatroi1/claude-profiles"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Claude Profiles.app"

  # The app is ad-hoc signed, not notarized. Without this, Gatekeeper refuses
  # its first launch because brew keeps the download's quarantine flag.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Claude Profiles.app"]
  end

  uninstall quit: "tech.omelet.ClaudeProfiles"

  # Profile settings, sync state and the data folders of profiles created in
  # the app (moved to the Trash). Claude's own folder and ~/.claude stay.
  zap trash: "~/Library/Application Support/tech.omelet.ClaudeProfiles"
end
