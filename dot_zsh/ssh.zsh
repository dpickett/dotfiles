# Restore terminal state after an SSH session.
#
# Remote programs (nvim, tmux, fzf, …) turn on terminal modes by sending
# escape sequences: the kitty keyboard protocol, mouse reporting, bracketed
# paste, the alternate screen. They send the matching "off" sequences when
# they exit. If the connection drops instead, those never arrive and the
# local terminal stays in that mode — keystrokes come back as escape
# sequences instead of characters.

_term_restore() {
  [[ -o interactive ]] || return 0

  local fd
  if [[ -t 1 ]]; then
    fd=1
  elif [[ -t 2 ]]; then
    fd=2
  else
    return 0
  fi

  stty sane <&$fd 2>/dev/null
  {
    printf '\033[<9u'                                     # pop leaked kitty keyboard stack entries
    printf '\033[=0;1u'                                   # clear any kitty keyboard flags still set
    printf '\033[?1049l'                                  # leave the alternate screen
    printf '\033[?2004l'                                  # disable bracketed paste
    printf '\033[?1000l\033[?1002l\033[?1003l\033[?1006l' # disable mouse reporting
    printf '\033[?1l\033>'                                # normal cursor keys and keypad
    printf '\033[?7h'                                     # re-enable autowrap
    printf '\033[?25h'                                    # show the cursor
    printf '\033[r'                                       # reset the scroll region
    printf '\033[0m'                                      # reset colors and attributes
  } >&$fd
}

ssh() {
  command ssh "$@"
  local ret=$?
  _term_restore
  return $ret
}
