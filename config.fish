if status is-interactive
# Commands to run in interactive sessions can go here
end

/opt/homebrew/bin/brew shellenv | source
starship init fish | source
rbenv init - fish | source
nvm use latest

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# prek
COMPLETE=fish prek | source

set -g fish_color_command green
set -gx HF_HUB_ENABLE_HF_TRANSFER 1
