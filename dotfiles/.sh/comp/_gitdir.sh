# gitdir autocompletion for subdirectories
_gitdir_complete() {
  local cur=${COMP_WORDS[COMP_CWORD]}
  local base_paths=$(rg --hidden --files "$GITDIR" -g '**/.git/HEAD' | sed "s|$GITDIR/||" | sed "s|/.git/HEAD$||" | sort -u)

  if [[ $cur == */* ]]; then
    local prefix=${cur%/*}/
    local remainder=${cur##*/}
    local matches=$(echo "$base_paths" | grep "^$prefix" | sed "s|^$prefix||")
    COMPREPLY=($(compgen -W "$matches" -- "$remainder"))
  else
    local matches=$(echo "$base_paths" | grep -o "[^/]*$")
    COMPREPLY=($(compgen -W "$matches" -- "$cur"))
  fi
}

complete -F _gitdir_complete gitdir
