# Link skills authored in this repo (skills/<name>/SKILL.md) into the agent dirs.
set -e
mkdir -p "$HOME/.agents/skills" "$HOME/.claude/skills"
for dir in "${DOTFILES:-$HOME/dotfiles}"/skills/*/; do
  name="$(basename "$dir")"
  ln -sfn "${dir%/}" "$HOME/.agents/skills/$name"
  ln -sfn "../../.agents/skills/$name" "$HOME/.claude/skills/$name"
done
