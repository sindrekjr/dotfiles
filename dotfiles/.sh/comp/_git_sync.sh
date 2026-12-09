# first arg: source worktree name/path or a flag, second: --link or --unlink
__git_sync_candidates()
{
  case "$1" in
    1) __git_worktree_names; echo --link --unlink ;;
    2) echo --link --unlink ;;
  esac
}

_git_sync_complete()
{
  COMPREPLY=( $(compgen -W "$(__git_sync_candidates "$COMP_CWORD")" -- "${COMP_WORDS[COMP_CWORD]}") );
}

complete -F _git_sync_complete git-sync

# picked up by git's own completion for `git sync`; cword is offset by the `git` word
_git_sync() { __gitcomp "$(__git_sync_candidates $((cword - 1)))"; }
