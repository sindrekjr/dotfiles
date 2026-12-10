# git <sub>: run shell function git-<sub> in this shell if defined (e.g. git-hop), else real git (which finds bin/git-<sub>)
git() {
  declare -F "git-$1" >/dev/null && { local sub=$1; shift; "git-$sub" "$@"; return; }
  command git "$@"
}

# Print the path a hop to <name> or - would land on
__git_hop_target() {
  case "$1" in
    -) [ -n "$GIT_HOP_OLDPWD" ] || { echo "git-hop: no previous worktree" >&2; return 1; }; echo "$GIT_HOP_OLDPWD" ;;
    *) git-worktree-path "$1" ;;
  esac
}

# cd to a path, remembering the origin for `git hop -`
__git_hop_to() {
  local origin=$PWD
  cd "$1" && GIT_HOP_OLDPWD=$origin
}

# git-hop <name>  cd to a worktree, see bin/git-worktree-path for matching
# git-hop -       cd back to where the last hop started, like `cd -`
git-hop() {
  [ -n "$1" ] || { git worktree list; return 1; }

  local target
  target=$(__git_hop_target "$1") || return
  __git_hop_to "$target"
}

# git-hop, but a critter travels there first; see bin/worktree-critter
__git_hop_with() {  # __git_hop_with <critter> <name|->
  [ -n "$2" ] || { git worktree list; return 1; }

  local target
  target=$(__git_hop_target "$2") || return
  worktree-critter "$1" "$PWD" "$target"
  __git_hop_to "$target"
}

# git-squirrel <name|->  git-hop, but a squirrel leaps there branch to branch
# git-fly <name|->       git-hop, but a bird flies there treetop to treetop
git-squirrel() { __git_hop_with squirrel "$1"; }
git-fly()      { __git_hop_with bird     "$1"; }
