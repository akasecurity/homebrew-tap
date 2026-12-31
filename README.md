<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/strip-dark.svg">
  <img src="assets/strip-light.svg" alt="homebrew-tap by AKA Security: a Homebrew tap for AKA Security tools. A short slice of road with one truck labeled brew." width="100%">
</picture>

Homebrew formulae for [AKA Security](https://akasecurity.io) tools.

```bash
brew tap akasecurity/tap
brew install akasecurity/tap/aka
brew install akasecurity/tap/aka-claude-tools
brew install akasecurity/tap/preflight
brew install akasecurity/tap/oupdate
```

## Formulae

- **[aka](https://github.com/akasecurity/ai-tc)** — the `aka` CLI for AI Traffic Control, a
  local-first security control plane for AI coding agents. A self-contained binary with its own
  runtime, so no Node.js is needed. Apple-silicon macOS and Linux (x64, arm64); on an Intel Mac,
  use `npm install -g @akasecurity/cli` (Node.js 24+) instead. Run `aka init` after installing, and
  `brew upgrade aka` to update.
- **[aka-claude-tools](https://github.com/akasecurity/aka-claude-tools)** — guards for Claude Code, plus a hardened baseline:
  clean context, locked credentials, guarded egress. Needs `jq` + `bun`.
- **[preflight](https://github.com/akasecurity/preflight-skills)** — an independent multi-model
  review crew for coding agents: two blind cross-family reads plus an independent judge. Report-only.
  Needs `node`.
- **[oupdate](https://github.com/akasecurity/oUpdate)** — keeps a Mac's Homebrew formulae and casks
  and global npm packages up to date, putting each update through its checks first; a model reads
  npm global packages and formulae from third-party taps before they land. Needs `bun`. Run
  `oupdate setup` once to choose the reviewing model and where its key is kept, and
  `oupdate host --apply --dry-run` to see what a run would do.

The other AKA tool kits are not in this tap. Each installs from its own repository:
[aka-codex-tools](https://github.com/akasecurity/aka-codex-tools), [aka-agy-tools](https://github.com/akasecurity/aka-agy-tools),
[aka-pi-tools](https://github.com/akasecurity/aka-pi-tools) and [aka-opencode-tools](https://github.com/akasecurity/aka-opencode-tools).

`aka-claude-tools`, `preflight` and `oupdate` install from each project's tagged source tarball — no npm
required. `aka` installs the prebuilt archive its release publishes, and its formula is written by
that release: every `bin-v*` release of [ai-tc](https://github.com/akasecurity/ai-tc) renders
`Formula/aka.rb` from its own checksums and commits it here. For in-agent plugin installs, use the
[marketplace](https://github.com/akasecurity/marketplace) instead.

If Homebrew reports it cannot link `bin/aka`, an npm-installed copy is in the way: run
`npm uninstall -g @akasecurity/cli` and install again. `brew uninstall aka` removes the binary
only; [what stays behind](https://github.com/akasecurity/ai-tc/blob/main/tools/installer/README.md#uninstalling)
includes your local store under `~/.aka`.

Each formula installs its upstream project under that project's own license. <https://akasecurity.io>
