AWS
===

Shows the active AWS profile in the prompt.

This module isn't part of prezto. It lives in yadr (`zsh/prezto-modules/aws`), and
the installer links it into `zsh/prezto/modules/` because this prezto version only
loads modules from there. Enable it by adding `'aws'` to the `pmodule` list in
`zpreztorc`.

Functions
---------

  - `aws-info` sets `$aws_info[profile]` from `$AWS_PROFILE` (or `unset` when it
    isn't set), formatted with the style below.

Settings
--------

    zstyle ':prezto:module:aws:info:profile' format 'AWS Profile: %p'

`%p` is replaced by the profile name. Themes call `aws-info` from their precmd hook
and show `${aws_info[profile]}` in the prompt.
