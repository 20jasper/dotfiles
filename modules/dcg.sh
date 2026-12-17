set -e
mkdir -p "$HOME/.config/dcg"
ln -sfn "${DOTFILES:-$HOME/dotfiles}/.config/dcg/config.toml" "$HOME/.config/dcg/config.toml"
ln -sfn "${DOTFILES:-$HOME/dotfiles}/.config/dcg/packs" "$HOME/.config/dcg/packs"

# Registers the hooks (Claude settings, opencode plugin, ...). --force is needed
# so a stale hook path/matcher committed from another machine gets replaced
# instead of being treated as already installed. dcg writes the version-pinned
# binary path into the symlinked settings.json; the mise pin keeps it identical
# on every machine, so this should leave git clean.
dcg install --force
# The opencode plugin is a separate target and goes stale after a dcg bump.
dcg install --opencode --force
dcg doctor || echo "dcg doctor reported issues (see above)" >&2
