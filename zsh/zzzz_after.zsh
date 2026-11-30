# Load any custom after code
#
# The (N) glob qualifier makes a missing or empty directory a no-op,
# so there's no need to spawn `ls` to check first.
for config_file ($HOME/.zsh.after/*.zsh(N)) source $config_file
