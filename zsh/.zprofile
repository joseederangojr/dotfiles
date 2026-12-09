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

# Colima / Docker
export DOCKER_HOST="unix://$HOME/.config/colima/default/docker.sock"

# Composer
export PATH="$HOME/.config/composer/vendor/bin:$PATH"

# Opencode
export PATH="$HOME/.opencode/bin:$PATH"

# Bun
export PATH="$HOME/.bun/bin:$PATH"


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
  --color='bg:#2e383c,bg+:#353f44,border:#434f55,fg:#d3c6aa,fg+:#d3c6aa,header:#7fbbb3,hl:#7fbbb3,hl+:#7fbbb3,info:#859289,marker:#a7c080,pointer:#e69875,prompt:#dbbc7f,query:#d3c6aa,spinner:#83c092'
)


export FZF_DEFAULT_OPTS="${(j: :)FZF_DEFAULT_OPTS_ARR}"
# FZF
export FZF_DEFAULT_COMMAND='fd --type file --follow --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

# Everforest Dark Medium theme
export FZF_DEFAULT_OPTS="
  --color=bg:#2e383c,bg+:#353f44,border:#434f55,fg:#d3c6aa,fg+:#d3c6aa,header:#7fbbb3,hl:#7fbbb3,hl+:#7fbbb3
  --color=info:#859289,prompt:#dbbc7f,pointer:#e69875,query:#d3c6aa
  --color=marker:#a7c080,spinner:#83c092"

# Zoxide
export _ZO_FZF_OPTS="$FZF_DEFAULT_OPTS --select-1 --exit-0"

# Settings: less
export LESS='-cigRS -j4 -x4 -#5 -z-10'

# Cleanup environment variables
unset MAIL
unset DEBUGINFOD_URLS
