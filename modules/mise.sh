set -e
# The installer drops mise in ~/.local/bin, which is not on PATH yet in this process.
export PATH="$HOME/.local/bin:$PATH"
if ! command -v mise &>/dev/null; then
  curl https://mise.run | sh
else
  mise self-update -y || echo "mise self-update skipped" >&2
fi
source "$HOME/.cargo/env" 2>/dev/null || true

dotfiles="${DOTFILES:-$HOME/dotfiles}"
mkdir -p "$HOME/.config/mise"
ln -sfn "$dotfiles/.config/mise/config.toml" "$HOME/.config/mise/config.toml"
# The symlink target lives outside ~/.config/mise, so mise treats it as untrusted.
mise trust "$dotfiles/.config/mise/config.toml"
mise install -y
