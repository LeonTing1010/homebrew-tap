# Auto-bumped by tap-core release.yml `homebrew-update` job (release-bot@taprun.dev).
# Do not edit by hand — manual edits will be overwritten on next release.
# Drift-checked by public/scripts/lint-cli-drift.ts (cross-repo: cli.yml ↔ this version line).
class Taprun < Formula
  desc "Interface automation runtime — programs beat prompts"
  homepage "https://taprun.dev"
  version "0.30.3"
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
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.3/tap-macos-arm64"
      sha256 "9bcf730240a44c40488b7b369d2c2294c0dcc1d785c0b2a94461f0a8c974b8ca"
    else
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.3/tap-macos-x64"
      sha256 "7ff450211fb82fa914f279397e44eafadcb2a3ff1c0a7595b0e3e9135e93711b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.3/tap-linux-arm64"
      sha256 "6b6afa5c7dff6e52cc96ce39169133c45899a9e5856f755cc263b976cb5c3467"
    else
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.3/tap-linux-x64"
      sha256 "5a7ab255b7765a607d299121bf035a6885335b7d452c3fd042fb11aa378d611d"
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
