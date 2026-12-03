# we want debian defaults
source /etc/skel/.bashrc

export GOPATH="$HOME/.go"
export PATH="$PATH:$GOROOT/bin:$GOPATH/bin"
export PATH="$PATH:$HOME/.local/bin"
export PATH="$PATH:$HOME/.dot-files/bin"
export DATE=$(date '+%Y-%m-%d')

if [ -d "$HOME/.cargo/bin" ] ; then
    PATH="$HOME/.cargo/bin:$PATH"
fi

export HISTFILE="$HOME/.bash_history"
export HISTSIZE=1000000
export HISTFILESIZE=1000000
shopt -s histappend
PROMPT_COMMAND='history -a'

if [ -x "$(command -v fzf)" ]; then
    # assuming debian location
    source /usr/share/doc/fzf/examples/key-bindings.bash
    export FZF_DEFAULT_COMMAND='fdfind --type f'
    export FZF_ALT_C_COMMAND='fdfind --exclude={calibre,dl,R,mail} --type d'
    source "$HOME/.dot-files/bash/fzf.bash"
fi

if [ -x "$(command -v nnn)" ]; then
    source "$HOME/.dot-files/bash/nnn.bash"
fi

if [ -x "$(command -v tmux)" ]; then
    source "$HOME"/.dot-files/bash/tmux-autocomplete.bash
fi

if [ -e "$HOME"/.dot-files/bash/secrets.bash ]; then
    source "$HOME"/.dot-files/bash/secrets.bash
fi

if [ -x "$(command -v lazygit)" ]; then
    gg() {
      local f d
      f=$(mktemp "${TMPDIR:-/tmp}/lazygit-newdir.XXXXXX") || return 1
      LAZYGIT_NEW_DIR_FILE=$f lazygit "$@"
      if [ -s "$f" ]; then
        d=$(cat "$f")
        [ -d "$d" ] && cd "$d"
      fi
      rm -f "$f"
    }
fi

# ctrl-z as toggle between suspend and resume
if [[ $- == *i* ]]; then
  stty susp undef
  bind '"\C-z":" fg\015"'
fi

pi() {
    ( cd "$HOME/projects" && exec sardine pi "$@" )
}
