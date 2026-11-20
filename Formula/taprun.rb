# Auto-bumped by tap-core release.yml `homebrew-update` job (release-bot@taprun.dev).
# Do not edit by hand — manual edits will be overwritten on next release.
# Drift-checked by public/scripts/lint-cli-drift.ts (cross-repo: cli.yml ↔ this version line).
class Taprun < Formula
  desc "Interface automation runtime — programs beat prompts"
  homepage "https://taprun.dev"
  version "0.30.2"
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
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.2/tap-macos-arm64"
      sha256 "f1ee3636f7005fa87edcd82deb2f86261ae0a7ed01cc29de52c36149a17fa75c"
    else
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.2/tap-macos-x64"
      sha256 "68d162f19acc810fab17c98c94079baf0e83f3920534d7a55aada68cd9cae0a3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.2/tap-linux-arm64"
      sha256 "70a58ab8656e8bdce4af4a54334da5754763ed141877437533b6f97764253a26"
    else
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.2/tap-linux-x64"
      sha256 "7c3370d2e8b045a41b8049c3ccf1d2705b431a9785732847e6eac0bf8dd1922c"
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
