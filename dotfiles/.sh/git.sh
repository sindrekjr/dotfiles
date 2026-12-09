# git <sub>: run shell function git-<sub> in this shell if defined (e.g. git-hop), else real git (which finds bin/git-<sub>)
git() {
  declare -F "git-$1" >/dev/null && { local sub=$1; shift; "git-$sub" "$@"; return; }
  command git "$@"
}

# git-hop <name>  cd to a worktree, see bin/git-worktree-path for matching
git-hop() {
  [ -n "$1" ] || { git worktree list; return 1; }

  local target
  target=$(git-worktree-path "$1") || return
  cd "$target"
}
