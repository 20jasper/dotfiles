---
name: worktrees
description: Create and organize git worktrees. Use whenever creating, moving, listing, or cleaning up git worktrees, or when worktrees are scattered across directories. All worktrees live in ~/coding/worktrees/<repo>-<name>.
---

# Git worktrees

## Rule

Every worktree lives in `~/coding/worktrees/<repo>-<name>`. Never create one as a
sibling of the repo in `~/coding`, inside `<repo>/.claude/worktrees`, or in `/tmp`
when it should outlive the session.

```bash
git -C ~/coding/<repo> worktree add ~/coding/worktrees/<repo>-<name> -b <branch>
```

Use `<repo>-` as a prefix so names stay unique and sort by repo.

## Tidy up scattered worktrees

```bash
~/.agents/skills/worktrees/scripts/gather-worktrees.sh                  # dry run
~/.agents/skills/worktrees/scripts/gather-worktrees.sh --apply          # move
~/.agents/skills/worktrees/scripts/gather-worktrees.sh --include-claude --apply
```

The script uses `git worktree move`. Git refuses that when the worktree has
submodules, so it falls back to `mv` + `git worktree repair` and then rewrites the
relative submodule `.git` files. Worktrees outside `~/coding`, prunable ones, and
ones whose target exists are skipped with a reason.

## Cleanup

- Stale entries (`prunable` in `git worktree list`): `git -C <repo> worktree prune`
- Finished branch: `git worktree remove <path>`, then delete the branch if merged.
- Tell the user to restart any terminal or editor open in a moved path.
