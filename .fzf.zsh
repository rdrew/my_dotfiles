# Setup fzf
# ---------
if [[ ! "$PATH" == */Users/rdrew/.fzf/bin* ]]; then
  PATH="${PATH:+${PATH}:}/Users/rdrew/.fzf/bin"
fi

source <(fzf --zsh)
