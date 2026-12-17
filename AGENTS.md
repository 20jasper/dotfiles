# dotfiles

Public repo, deployed by `./install <profile>` (modules in `modules/`, profiles in `profiles/`).

- Never add secrets or work/client-specific content.
- Edit files here, not their symlinks in `~`.
- Modules must be safe to rerun and must use `${DOTFILES:-$HOME/dotfiles}`, never a hardcoded path.
- `.claude/settings.json` is symlinked to `~/.claude/settings.json` and dcg rewrites its hook path. The dcg version in `.config/mise/config.dev.toml` is pinned on purpose: bump it, run `bash modules/dcg.sh`, commit `settings.json`.
- Test install changes in a clean container (Fedora) instead of trusting this machine: it has state a fresh machine lacks.
- Don't commit or push unless asked.
