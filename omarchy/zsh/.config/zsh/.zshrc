# Interactive zsh for Omarchy, stowed from ~/dev/dotfiles/omarchy/zsh.
#
# No plugin manager: zap is not installed and not wanted here. Prompt is starship
# (~/.config/starship.toml is Omarchy-managed and rewritten on theme change).
#
# The macOS Karabiner mappings (caps tap = Esc, hold = Ctrl; Alt <-> Super) are applied at
# the evdev layer by keyd, not by `setxkbmap` / `xcape` as in arch/zsh: Hyprland is
# Wayland-only and keyd also covers TTYs. See ../keyd/etc/keyd/default.conf.
# Fallback without keyd: kb_options = "altwin:swap_lalt_lwin,caps:escape" in
# ~/.config/hypr/input.lua (loses the tap/hold behaviour on caps lock).

export ZDOTDIR="$HOME/.config/zsh"

source "$ZDOTDIR/zsh-exports"
source "$ZDOTDIR/zsh-aliases"
source "$ZDOTDIR/zsh-functions"

# Emacs keys, even when EDITOR/VISUAL is nvim. Same bindings as arch/zsh.
bindkey -e
if [[ -o zle ]]; then
  autoload -U up-line-or-beginning-search
  zle -N up-line-or-beginning-search
  bindkey '^P' up-line-or-beginning-search
fi
bindkey '^F' end-of-line

HISTFILE="${HISTFILE:-${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history}"
HISTSIZE=100000
SAVEHIST=100000
mkdir -p "${HISTFILE:h}"
setopt hist_ignore_dups hist_verify inc_append_history share_history

autoload -Uz compinit
compinit

command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"
command -v mise >/dev/null 2>&1 && eval "$(mise activate zsh)"
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"
# fzf's key-bindings snapshot and restore every shell option, and restoring `zle` fails with
# "can't change option: zle" in a shell that has no terminal (agents, `zsh -ic`). Real
# terminals are fine; skip the file where there is nothing to bind to.
if [ -t 0 ] && [ -f /usr/share/fzf/key-bindings.zsh ]; then
  source /usr/share/fzf/key-bindings.zsh
fi
