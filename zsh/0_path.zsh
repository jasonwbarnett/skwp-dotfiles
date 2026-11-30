# path, the 0 in the filename causes this to load first

pathAppend() {
  # Only adds to the path if it's not already there
  (( ${path[(Ie)$1]} )) || path+=("$1")
}

# Remove duplicate entries from PATH (keeps the first occurrence of each).
# Done in-shell: the old `echo "$PATH" | awk -v RS=':' ...` pipeline split entries on
# whitespace, which truncated directories containing spaces (e.g. Rex's
# ".../Application Support/.../Rex Server.app/Contents/MacOS", breaking the `rex` CLI),
# and it cost an awk + two egrep processes on every shell start.
typeset -gU path

pathAppend "$HOME/.yadr/bin"
pathAppend "$HOME/.yadr/bin/yadr"
