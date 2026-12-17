ln -sfn "${DOTFILES:-$HOME/dotfiles}/.bashrc" "$HOME/.bashrc"
ln -sfn "${DOTFILES:-$HOME/dotfiles}/.profile" "$HOME/.profile"
ln -sfn "${DOTFILES:-$HOME/dotfiles}/prompt" "$HOME/.bash_prompt"
