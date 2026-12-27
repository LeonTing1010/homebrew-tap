# Auto-bumped by tap-core release.yml `homebrew-update` job (release-bot@taprun.dev).
# Do not edit by hand — manual edits will be overwritten on next release.
# Drift-checked by public/scripts/lint-cli-drift.ts (cross-repo: cli.yml ↔ this version line).
class Taprun < Formula
  desc "Interface automation runtime — programs beat prompts"
  homepage "https://taprun.dev"
  version "0.30.4"
  license :cannot_represent
  # `brew install LeonTing1010/tap/tap` (the original install command in
  # docs / blog posts / user terminals) must continue to resolve. Per
  # ADR `2026-05-09-userspace-via-standards.md` Tier 0: install command
  # strings frozen by user keystroke; rename = userspace break unless
  # the old name keeps resolving. The rename `tap → taprun` is declared
  # in the tap-level `formula_renames.json` (Homebrew's documented
  # mechanism for third-party tap renames; the in-formula `oldname` /
  # `oldnames` DSL is homebrew-core-only and was rejected at load time
  # by Homebrew 5.x). Replaces the v0.4.0 orphan Formula/tap.rb.

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.4/tap-macos-arm64"
      sha256 "be933794b7a1d4507ec45fcf2c2b4ca6c4d769f70bcfef53e3633c9016903dfc"
    else
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.4/tap-macos-x64"
      sha256 "8885e58f4d28bd150c1c673a2396495795334687435fde57ac804bedb40b3ea0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.4/tap-linux-arm64"
      sha256 "1482e91436a4e947e2dcf21faa0bf2433ac68eb96e06aa542eaa77f00d8b1e28"
    else
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.4/tap-linux-x64"
      sha256 "b5911a35f274a7aac6fb041a8b5563f75e253ce81bce406692ba8bdaace961b0"
    end
  end

  def install
    binary_name = stable.url.split("/").last
    bin.install binary_name => "tap"
  end

  test do
    system "#{bin}/tap", "config", "list"
  end
end
