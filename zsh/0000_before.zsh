# Load any user customizations prior to load
#
# The (N) glob qualifier makes a missing or empty directory a no-op,
# so there's no need to spawn `ls` to check first.
for config_file ($HOME/.zsh.before/*.zsh(N)) source $config_file
