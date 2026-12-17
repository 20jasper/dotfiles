# Third-party skills, installed with the skills CLI that mise provides
# (npm:skills in config.dev.toml). Run after mise-dev.
# Only installs what is missing: `skills add` rewrites timestamps in the synced
# lock file on every run. Upgrade with `skills update -g -y`.
set -e
command -v skills >/dev/null || { echo "skills CLI missing: run the mise-dev module first" >&2; exit 1; }

# add <skill> <source>
add() {
  [ -e "$HOME/.agents/skills/$1" ] || skills add "$2" -g -s "$1" -y
}

add vitest antfu/skills
add pnpm antfu/skills
add test-driven-development neolabhq/context-engineering-kit
add codspeed-optimize CodSpeedHQ/codspeed
add worktrunk max-sixty/worktrunk
