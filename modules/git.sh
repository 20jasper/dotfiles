dotfiles="${DOTFILES:-$HOME/dotfiles}"
ln -sfn "$dotfiles/gitconfig" "$HOME/.gitconfig"
mkdir -p "$HOME/.config/git"
ln -sfn "$dotfiles/.config/git/ignore" "$HOME/.config/git/ignore"
