# Auto-bumped by tap-core release.yml `homebrew-update` job (release-bot@taprun.dev).
# Do not edit by hand — manual edits will be overwritten on next release.
# Drift-checked by public/scripts/lint-cli-drift.ts (cross-repo: cli.yml ↔ this version line).
class Taprun < Formula
  desc "Interface automation runtime — programs beat prompts"
  homepage "https://taprun.dev"
  version "0.30.5"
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
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.5/tap-macos-arm64"
      sha256 "92cc39fd114c517e55a5f28693452993a42387df13bafd2e54746d299992e81a"
    else
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.5/tap-macos-x64"
      sha256 "d12847307e218dcd8e9bacae275162c42bde1579a4d52d63ef1a27c59f688924"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.5/tap-linux-arm64"
      sha256 "3dfadb3349f7621bf6d9238ed7cdb3e1471ff000bda922a31f73877beddf02c4"
    else
      url "https://github.com/LeonTing1010/tap/releases/download/v0.30.5/tap-linux-x64"
      sha256 "e71217bc151817f8b99521ca23c82183d62ad681c7f9ba62cb296f1e73e27d65"
    end
  end

  def install
    binary_name = stable.url.split("/").last
    bin.install binary_name => "tap"
  end

  test do
    ENV["TAP_HOME"] = (testpath/".tap").to_s
    assert_equal version.to_s, shell_output("#{bin}/tap --version").strip
    assert_equal "[]", shell_output("#{bin}/tap list").strip
  end
end
