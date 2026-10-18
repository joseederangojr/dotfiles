source $HOME/.zprofile

# Config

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
alias c='composer'
alias art='php artisan'

# Aliases: rg
alias rg="rg --hidden --smart-case --glob='!.git/' --no-search-zip --trim --colors=line:fg:black --colors=line:style:bold --colors=path:fg:magenta --colors=match:style:nobold"

# Aliase: Node
alias n='node'

alias reload="exec zsh"

# Aliases pi
alias sup='pi --no-session -p'

# Aliases Zoxide
alias cd="z"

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
