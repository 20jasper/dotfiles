#!/usr/bin/env bash
# Move every linked git worktree of each repo in ROOT into ROOT/worktrees/.
# Uses `git worktree move` so git metadata stays valid.
# Dry run by default. Pass --apply to move.
#   --apply           actually move
#   --include-claude  also move worktrees under <repo>/.claude/worktrees
#   ROOT=/path        override root (default ~/coding)
set -euo pipefail

ROOT="${ROOT:-$HOME/coding}"
DEST="$ROOT/worktrees"
apply=0; include_claude=0
for a in "$@"; do
  case "$a" in
    --apply) apply=1 ;;
    --include-claude) include_claude=1 ;;
    -h|--help) sed -n '2,8p' "$0"; exit 0 ;;
    *) echo "unknown arg: $a" >&2; exit 2 ;;
  esac
done


# Submodule .git files hold relative paths; re-point them after a mv.
fix_submodule_gitfiles() {
  local old="$1" new="$2" gf d rel abs
  while IFS= read -r gf; do
    d="$(dirname "$gf")"; rel="$(sed -n 's/^gitdir: //p' "$gf")"
    abs="$(realpath -m "$old/${d#"$new"/}/$rel")"
    [ -d "$abs" ] || continue
    echo "gitdir: $(realpath -m --relative-to="$d" "$abs")" > "$gf"
    git config --file "$abs/config" core.worktree "$(realpath -m --relative-to="$abs" "$d")"
  done < <(find "$new" -mindepth 2 -maxdepth 6 -name .git -type f -not -path '*/node_modules/*')
}

mkdir -p "$DEST"
moved=0; skipped=0

# Main repos only: .git is a directory (linked worktrees have a .git file).
for repo in "$ROOT"/*/; do
  repo="${repo%/}"
  [ -d "$repo/.git" ] || continue

  main=""
  path=""; flags=""
  # porcelain: blocks separated by blank lines; first block is main worktree
  while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in
      "worktree "*) path="${line#worktree }"; flags="" ;;
      prunable*|locked*) flags="$flags ${line%% *}" ;;
      "")
        if [ -z "$main" ]; then main="$path"
        elif [ -n "$path" ]; then
          # --- process linked worktree $path ---
          name="$(basename "$path")"
          target="$DEST/$name"
          case "$path" in
            "$DEST"/*) : ;;  # already in place
            *)
              if [[ "$path" == "$main/.claude/worktrees/"* ]]; then
                # generic names (stack, heading...): prefix with repo name
                target="$DEST/$(basename "$main")-$name"
              fi
              if [ "$include_claude" -eq 0 ] && [[ "$path" == "$main/.claude/worktrees/"* ]]; then
                echo "skip (claude-managed): $path"
              elif [[ "$path" != "$ROOT"/* ]]; then
                echo "skip (outside $ROOT): $path"; skipped=$((skipped+1))
              elif [[ "$flags" == *prunable* || "$flags" == *locked* ]]; then
                echo "skip ($flags ): $path  -> run 'git -C $main worktree prune' for prunable"; skipped=$((skipped+1))
              elif [ -e "$target" ]; then
                echo "skip (target exists): $path -> $target"; skipped=$((skipped+1))
              else
                echo "move: $path -> $target"
                if [ "$apply" -eq 1 ]; then
                  if ! git -C "$main" worktree move "$path" "$target" 2>/dev/null; then
                    # submodules: git refuses to move, so mv + repair
                    if mv "$path" "$target" && git -C "$main" worktree repair "$target"; then
                      fix_submodule_gitfiles "$path" "$target"
                      echo "  (fallback mv+repair ok)"
                    else
                      echo "  FAILED: $path" >&2; skipped=$((skipped+1)); moved=$((moved-1))
                    fi
                  fi
                fi
                moved=$((moved+1))
              fi ;;
          esac
        fi
        path=""; flags="" ;;
    esac
  done < <(git -C "$repo" worktree list --porcelain; echo)
done

verb="would move"; [ "$apply" -eq 1 ] && verb="moved"
echo "$verb $moved, skipped $skipped"
[ "$apply" -eq 1 ] || echo "dry run. rerun with --apply"
