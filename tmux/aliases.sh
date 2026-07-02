# tmux aliases — part of https://github.com/pchalasani/mac-setup
#
# Source this from your ~/.zshrc (or ~/.bashrc):
#   source /path/to/mac-setup/tmux/aliases.sh

alias tmnew="tmux new -s "          # tmnew <name> : create a new named session
alias tmls="tmux ls"                # tmls         : list sessions
alias tma="tmux a -t "              # tma <name>   : attach to a named session
alias tmk="tmux kill-session -t "   # tmk <name>   : kill a named session
alias tmd="tmux detach"             # tmd          : detach from current session

# The two below need the tmux-resurrect plugin (installed via TPM).
# Restore the last saved session:
alias tmr='tmux new-session -d -s dummy \; run-shell ~/.tmux/plugins/tmux-resurrect/scripts/restore.sh \; kill-session -t dummy \; attach'
# Save the current session right now:
alias tms='tmux run-shell ~/.tmux/plugins/tmux-resurrect/scripts/save.sh'
