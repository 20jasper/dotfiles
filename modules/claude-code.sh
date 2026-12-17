mkdir -p "$HOME/.claude"
ln -sfn "${DOTFILES:-$HOME/dotfiles}/.claude/settings.json" "$HOME/.claude/settings.json"

mkdir -p "$HOME/.agents"
ln -sfn "${DOTFILES:-$HOME/dotfiles}/.agents/.skill-lock.json" "$HOME/.agents/.skill-lock.json"
