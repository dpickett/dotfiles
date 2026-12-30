# Plannotator in remote mode: no browser opened on this machine, and sessions
# on a fixed range of ports that can be forwarded. Each session takes the first
# free port, so up to 12 can be open at once. Values already in the environment
# win.
export PLANNOTATOR_REMOTE=${PLANNOTATOR_REMOTE:-1}
export PLANNOTATOR_PORT=${PLANNOTATOR_PORT:-19432-19443}
