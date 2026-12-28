#!/usr/bin/env sh
set -eu
list_file="$1"
LC_ALL=C sort -u "$list_file" | while IFS= read -r wt; do
  [ -d "$wt" ] && state="present" || state="pruned"
  [ "$state" = "pruned" ] && git worktree prune >/dev/null 2>&1 || true
  printf "%s\t%s\n" "$wt" "$state"
done