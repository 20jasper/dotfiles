set -e
export PATH="$HOME/.local/bin:$PATH"
dotfiles="${DOTFILES:-$HOME/dotfiles}"
mkdir -p "$HOME/.config/mise"
ln -sfn "$dotfiles/.config/mise/config.dev.toml" "$HOME/.config/mise/config.dev.toml"
mise trust "$dotfiles/.config/mise/config.dev.toml"
MISE_ENV=dev mise install -y
