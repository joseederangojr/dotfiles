if [ -f $HOME/.profile ]; then
    source $HOME/.profile
fi
# Editor
export EDITOR=nvim

# Local binaries
export PATH="$PATH:$HOME/.local/bin"

# Go
export GOPATH=$HOME/go
export PATH="$PATH:$GOPATH/bin"

# Starship
export STARSHIP_CACHE="$HOME/.config/starship/cache"
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"

# pnpm
export PNPM_HOME="$HOME/.local/share/pnpm"

# xdg
export XDG_CONFIG_HOME="$HOME/.config"

# zsh
export ZSH_DIR=$HOME/.zsh
export ZSH_COMPLETIONS_DIR="$ZSH_DIR/completions"
export ZSH_PLUGIN_DIR="$ZSH_DIR/plugins"

# Homebrew
export HOMEBREW_PREFIX=/opt/homebrew

# Krew
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"

# Programs
export PAGER='less'

export VISUAL="${EDITOR}"


# Settings: fzf
FZF_DEFAULT_OPTS_ARR=(
  --scheme=history
  --ansi
  --exact
  --no-mouse

  # Reverse order
  --tac
  --layout=reverse

  # Styling
  --height=90%
  --min-height=7
  '--prompt="  "'
  --info=inline-right
  --border=none
  --no-scrollbar
  --no-separator
  --color='bg:#0f1419,bg+:#161a1f,border:#2a3136,fg:#dcd7ba,fg+:#c8c093,header:#7b8a8f,hl:#7fb4ca,hl+:#7fb4ca,info:#7b8a8f,marker:#e6b673,pointer:#e6b673,prompt:#e6b673,query:#dcd7ba,spinner:#e6b673'
)


export FZF_DEFAULT_OPTS="${(j: :)FZF_DEFAULT_OPTS_ARR}"

# Settings: less
export LESS='-cigRS -j4 -x4 -#5 -z-10'

# Cleanup environment variables
unset MAIL
unset DEBUGINFOD_URLS

# Composer
export PATH="$HOME/.composer/vendor/bin:$PATH"
