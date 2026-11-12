function virtualenv_prompt_info(){
  [[ -n ${VIRTUAL_ENV} ]] || return
  echo "(${VIRTUAL_ENV:t:gs/%/%%}) "
}

HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt APPEND_HISTORY         # append instead of overwriting the file
setopt INC_APPEND_HISTORY     # write each command as soon as it runs, not on exit
setopt SHARE_HISTORY          # share history across open terminals
setopt HIST_IGNORE_DUPS       # skip consecutive duplicates
setopt HIST_IGNORE_SPACE      # commands starting with a space aren't saved
setopt EXTENDED_HISTORY       # store timestamps and durations

# bindkey -v
bindkey ' ' magic-space
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word

# export HISTFILE=.zsh_history
export VIRTUAL_ENV_DISABLE_PROMPT=1

autoload -Uz vcs_info
precmd() { vcs_info }

autoload -Uz compinit
compinit

zstyle ':vcs_info:git:*' formats '%b'
setopt PROMPT_SUBST

eval "$(starship init zsh)"

alias ls="ls --color=auto"
alias k="kubectl"
alias h="helm"

### Environment Variables ###

export GROFF_NO_SGR=1

export EDITOR='nvim'
export MANPAGER='nvim +Man!'

## custom Path ##

[ -d "$HOME/.spicetify" ] && export PATH=$PATH:$HOME/.spicetify
[ -d "$HOME/.local/bin" ] && export PATH=$PATH:$HOME/.local/bin

[ -d "/usr/local/go" ] && export PATH=$PATH:/usr/local/go/bin
[ -d "$HOME/go" ] && export PATH=$PATH:$HOME/go/bin

[ -d "/usr/share/zsh-syntax-highlighting" ] && source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

[ -x "$(command -v kubectl)" ] && source <(kubectl completion zsh)
[ -x "$(command -v helm)" ] && source <(helm completion zsh)
[ -x "$(command -v thefuck)" ] && eval $(thefuck --alias)


[ -d "$HOME/.sdkman/candidates/java/current" ] && export JAVA_HOME="$HOME/.sdkman/candidates/java/current"
[ -d "$HOME/.sdkman/candidates/maven/current" ] && alias mvn="$HOME/.sdkman/candidates/maven/current/bin/mvn"

export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh";

# custom zshrc
[ -e $HOME/.zshrc_custom ] || touch $HOME/.zshrc_custom;
[ -x $HOME/.zshrc_custom ] || chmod a+x $HOME/.zshrc_custom;
[ -x $HOME/.zshrc_custom ] && source $HOME/.zshrc_custom;
