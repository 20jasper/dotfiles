# Third-party skills, installed with the skills CLI that mise provides
# (npm:skills in config.dev.toml). Run after mise-dev.
set -e
command -v skills >/dev/null || { echo "skills CLI missing: run the mise-dev module first" >&2; exit 1; }

skills add antfu/skills -g -s vitest -y
skills add antfu/skills -g -s pnpm -y
skills add neolabhq/context-engineering-kit -g -s test-driven-development -y
skills add CodSpeedHQ/codspeed -g -s codspeed-optimize -y
skills add blader/humanizer -g -y
skills add max-sixty/worktrunk -g -s worktrunk -y
