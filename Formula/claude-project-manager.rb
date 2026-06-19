class ClaudeProjectManager < Formula
  desc "Local macOS scheduler that polls GitHub and fires Claude Code routines"
  homepage "https://github.com/sixoverground/claude-project-manager"
  url "https://github.com/sixoverground/claude-project-manager/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "7bfc11ccad42b4ef47ed301fae32a4c7332073535156c99b0ff9a743af39aceb"
  license "MIT"

  depends_on "gh"
  depends_on "jq"
  depends_on :macos

  def install
    bin.install "cpm"
    pkgshare.install "templates", "prompts"
  end

  def caveats
    <<~EOS
      cpm requires the Claude Code CLI, which is not in Homebrew. Install it
      from https://docs.anthropic.com/en/docs/claude-code if you don't have it.

      Get started:
        cpm init

      User data lives in ~/.cpm/. Run 'cpm doctor' to verify dependencies.
    EOS
  end

  test do
    assert_match "Usage: cpm", shell_output("#{bin}/cpm help")
  end
end
