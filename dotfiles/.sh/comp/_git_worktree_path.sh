# worktree names git-worktree-path accepts: dir suffix (heimdall.1175 -> 1175) and branch
__git_worktree_names()
{
  command git worktree list --porcelain 2>/dev/null | awk '
    /^worktree / { name = $0; sub(/.*\//, "", name); sub(/.*\./, "", name); print name }
    /^branch /   { print substr($0, 19) }
  '
}

_git_worktree_path_complete()
{
  COMPREPLY=( $(compgen -W "$(__git_worktree_names)" -- "${COMP_WORDS[COMP_CWORD]}") );
}

complete -F _git_worktree_path_complete git-worktree-path git-hop git-squirrel git-fly

# picked up by git's own completion for `git worktree-path`, `git hop`, `git squirrel` and `git fly`
_git_worktree_path() { __gitcomp "$(__git_worktree_names)"; }
_git_hop() { _git_worktree_path; }
_git_squirrel() { _git_worktree_path; }
_git_fly() { _git_worktree_path; }
