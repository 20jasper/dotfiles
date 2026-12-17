dotfiles="${DOTFILES:-$HOME/dotfiles}"
mkdir -p "$HOME/.config/worktrunk"
ln -sfn "$dotfiles/.config/worktrunk/config.toml" "$HOME/.config/worktrunk/config.toml"
