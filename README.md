# sixoverground/homebrew-tap

Homebrew formulas for sixoverground tools.

## Install

```bash
brew install sixoverground/tap/cpm
```

## Formulas

- **cpm** — [Claude Project Manager](https://github.com/sixoverground/claude-project-manager), a local macOS scheduler that polls GitHub and fires Claude Code routines as soon as phase PRs merge.

## Bumping a formula

After tagging a new release in the source repo:

```bash
curl -sL https://github.com/sixoverground/claude-project-manager/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
```

Update the formula's `url` and `sha256`, commit, push.
