source $HOME/.zprofile

# Mise-en-place
if command -v  mise>/dev/null 2>&1; then
eval "$(mise activate zsh)"
fi

# Starship.rs
if command -v  starship>/dev/null 2>&1; then
eval "$(starship init zsh)"
fi

# Zoxide
if command -v  zoxide>/dev/null 2>&1; then
eval "$(zoxide init zsh)"
fi

# Atuin
if command -v atuin >/dev/null 2>&1; then
  eval "$(atuin init zsh)"
fi

# Worktrunk
if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi

function zq() {
  DIR=$(zoxide query -i "$@")
  [ -n "$DIR" ] && cd "$DIR" && e .
}

# SpinDB engine bins
if command -v spindb >/dev/null 2>&1; then
  for engine in mysql postgresql redis; do
    exe="$(spindb bin-path "$engine" 2>/dev/null)" || continue
    bin_dir="${exe%/*}"
    case ":$PATH:" in
      *":$bin_dir:"*) ;;
      *) PATH="$bin_dir:$PATH" ;;
    esac
  done
fi
# Aliases: docker
alias d='docker'
alias dc='docker compose'

# Aliases: tmux
alias ta='tmux attach'
alias tx='tmux kill-server'

# Aliases: PHP/Composer
alias p="php -dmemory_limit=1G"
alias c='composer'
alias cr="composer require"
alias ci="composer install"
alias cu="composer update"
alias crm="composer remove"
alias art='php artisan'
alias pa='php artisan'
alias pam="php artisan migrate"
alias paM="php artisan make"

# Aliases: rg
alias rg="rg --hidden --smart-case --glob='!.git/' --no-search-zip --trim --colors=line:fg:black --colors=line:style:bold --colors=path:fg:magenta --colors=match:style:nobold"

# Aliase: Node
alias n='node'

# Aliases pi
alias sup='pi --no-session -p'

# Aliases Zoxide
alias cd-og="builtin cd"
alias cd="z"

# Aliases bat
alias cat-og="/bin/cat"
alias cat="bat"

# Git
alias g=git
alias ga='git add'
alias gaa='git add .'
alias gb="git branch"
alias gbd="git branch -D"
alias gbD="git branch | grep -v main | xargs git branch -D"
alias gco="git checkout"
alias gcob="git checkout -b"
alias gcom="git checkout main"
alias gcm="git commit -m"
alias gcma="git commit --amend --no-edit"
alias gcmA="git commit --amend --edit"
alias gd="git diff"
alias gt="git tag"
alias gp="git push"
alias gpo="git push origin"
alias gpof="git push origin"
alias gP="git pull"
alias gs='git status'
alias gl='git log'
alias glog='git log --oneline --graph'

alias -s md=leaf
alias -s json=jless
alias -s yaml=jless
alias -s yml=jless
alias -s toml=bat

# Mise
alias m=mise
alias mi="mise install"
alias mu="mise use"
alias mU="mise update"
alias mug="mise use -g"
alias mUg="mise update -g"
alias mr="mise remove"
alias mrg="mise remove -g"
alias mR="mise run"


# Workmux
alias wm="workmux"
alias wma="workmux add"
alias wmo="workmux open"
alias wmr="workmux remove"
alias wml="workmux list"
alias wms="workmux sidebar"
alias wmd="workmux dashboard"


# Gomi
alias rmi="fd -d 1 -H -0 | fzf --read0 --print0 -m | xargs -0 -r gomi --"


# Global aliases
alias -g cpc="| pbcopy -"


# ZSH Plugins
# Completion defaults
setopt auto_menu         # show completion menu on successive tab press
setopt always_to_end
zstyle ':completion:*' special-dirs true

# Native zsh completion paths
fpath=("$ZSH_PLUGIN_DIR/zsh-completions/src" "$ZSH_COMPLETIONS_DIR" $fpath)

# zsh-autocomplete type ahead autocomplete
source $ZSH_PLUGIN_DIR/zsh-autocomplete/zsh-autocomplete.plugin.zsh


# ZSH Plugin: Auto autosuggestions 
source $ZSH_PLUGIN_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_STRATEGY=(history)

# ZSH Plugin: Syntax Highlighting
source $ZSH_PLUGIN_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets)
ZSH_HIGHLIGHT_MAXLENGTH=120

# ZSH Plugin: Zsh Abbr
source $ZSH_PLUGIN_DIR/zsh-abbr/zsh-abbr.zsh

# keyboard
# Force emacs keymap (disable vi normal mode in zsh line editor)
bindkey -e

bindkey -s ^f "$HOME/.local/bin/tmux-sessionizer\n"
bindkey ^y autosuggest-accept
bindkey '^ ' autosuggest-fetch
bindkey "\el" forward-word
bindkey "\eh" backward-word
bindkey  "\eL" end-of-line
bindkey "\eH" beginning-of-line


if [ -f $HOME/.postprofile ]; then
    source $HOME/.postprofile
fi
