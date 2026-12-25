# /etc/skel/.bashrc
#
# This file is sourced by all *interactive* bash shells on startup,
# including some apparently interactive shells such as scp and rcp
# that can't tolerate any output.  So make sure this doesn't display
# anything or bad things will happen !


# Test for an interactive shell.  There is no need to set anything
# past this point for scp and rcp, and it's important to refrain from
# outputting anything in those cases.
if [[ $- != *i* ]] ; then
	# Shell is non-interactive.  Be done now!
	return
fi


# Put your fun stuff here.
export N_PREFIX="$HOME/.local"
export PATH="$N_PREFIX/bin:$PATH"
export PATH="$PATH:$HOME/.cargo/bin"   # Rust binaries installed via `cargo install` (e.g. nts)
export XDG_CONFIG_HOME="$HOME/.config"

# Editors: use the WAITING emacsclient wrapper by absolute path so the calling
# program (git commit, sudoedit, ...) blocks until you finish the buffer.
# The no-wait ~/.local/bin/emacs is only for interactive launches ($mod+d emacs);
# a bare "emacs" would also make Emacs look for its files in the wrong place.
export EDITOR="$HOME/.local/bin/emacs-wait"
export VISUAL="$HOME/.local/bin/emacs-wait"
export SUDO_EDITOR="$HOME/.local/bin/emacs-wait"

alias edit="$HOME/.local/bin/emacs"
alias websearch="links html.duckduckgo.com/html"
alias memory="ps -eo rss,comm --sort=-rss | head | awk '{ if (NR > 1) { print \$1/1000 \" \" \$2} else print \$1 \" \" \$2 }'"
alias config='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'

# Apply the saved dark/light palette to this st window before tmux takes over
# the screen (new windows open in the current `theme`; toggling handles the
# rest live).
if [ -z "$TMUX" ] && command -v theme &> /dev/null; then
  theme emit-st 2>/dev/null
fi

# Claude Code rounds its colours to the 256-colour palette inside tmux unless
# told otherwise; tmux and st both handle exact colours here.
export CLAUDE_CODE_TMUX_TRUECOLOR=1

if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
  tmux attach-session -t default || tmux new-session -s default
fi
   
