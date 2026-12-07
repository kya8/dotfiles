# Common login environment
# Sourced by a login shell (bash, zsh)

# Only bash & zsh are supported.
if ( [ -n "$ZSH_VERSION" ] && [[ -o login ]] ) ||
   ( [ -n "$BASH_VERSION" ] && shopt -q login_shell ) ; then

# User-local PATH
if ! [[ "$PATH" =~ "$HOME/bin:$HOME/.local/bin:" ]]; then
    PATH="$HOME/bin:$HOME/.local/bin:$PATH"
fi
export PATH

# less
export LESS="-i -R -j 4"

export PAGER=less

if command -v nvim &> /dev/null ; then
    export VISUAL=nvim
else
    export VISUAL=vim
fi
export EDITOR=$VISUAL

export MAIL="${HOME}/.maildir"
export MBOX=$MAIL

# Linux-specifics
if [[ "$OSTYPE" == linux* ]]; then
    if [[ -z $LS_COLORS ]] && hash dircolors &>/dev/null ; then
        #echo "LS_COLORS not set. Using default value."
        eval "$(TERM=xterm-256color COLORTERM=1 dircolors -b)"
    fi

    export WINEDLLOVERRIDES=winemenubuilder.exe=d
fi

export LC_TIME=C.UTF-8
export LC_COLLATE=C.UTF-8

# WTF is 100 Fahrenheit?! 🦅🇺🇸
export LC_MEASUREMENT=C.UTF-8
# See also: https://github.com/linux-nvme/nvme-cli/issues/2456

else
    echo "Warning: I'm being sourced by a non-login or unsupported shell. Skipping." >&2
fi


# vim: ft=bash
