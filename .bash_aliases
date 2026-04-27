alias l='eza -al'
alias lt='eza --tree --level=2'

alias aliases="vim ~/dotfiles/.bash_aliases"
alias rc='nvim ~/.bashrc'
alias python='python3'
alias oc='opencode'

alias dev='cd dev'

alias q='exit'
alias -- -="cd -"

alias src="source ~/.bashrc"
alias vrc="nvim ~/.bashrc"

alias origin='git remote get-url origin'
alias branch='git branch --show-current'

vim() {
  if command -v nvim >/dev/null 2>&1; then
    command nvim "$@"
  else
    command vim "$@"
  fi
}
