if ! has_cmd 7z && has_cmd 7zz ; then
    alias 7z=7zz
fi

has_cmd sudo && alias sudo="sudo "

if has_bin git ; then
  alias git='TZ=UTC0 git'
  alias g=git
fi

if [[ ${OSTYPE} == linux* ]] && has_cmd systemctl ; then
  alias sc=systemctl
  alias scu="systemctl --user"
fi

if [[ "$OSTYPE" == darwin* ]] ; then
    alias cbc=pbcopy
    alias cbp=pbpaste
elif [ -n "$WAYLAND_DISPLAY" ] && has_cmd wl-copy ; then
    alias cbc=wl-copy
    alias cbp=wl-paste
elif [ -n "$DISPLAY" ] && has_cmd xclip ; then
    alias cbc="xclip -i -selection clipboard"
    alias cbp="xclip -o -selection clipboard"
fi

has_cmd container && alias ct=container

if has_cmd rc-service ; then
  alias rsc=rc-service
  alias rst=rc-status
  alias rup=rc-update
fi

# ----------------------------------------------------------

alias md="mkdir -p"
alias mv="mv -i"

(( ${+aliases[ls]} )) || alias ls="ls --color=auto"
alias l="ls -lh"
alias ll="ls -Alh"
alias lll="ls -alh"
alias d="dirs -v"
alias ...="cd ../.."
# alias o="less -i"

if [[ $OSTYPE == linux* ]]; then
case "${XDG_CURRENT_DESKTOP}" in
    *GNOME*)
        alias o="gio open"
        ;;
    KDE*)
        alias o=kde-open
        ;;
    *)
        alias o=xdg-open
        ;;
esac
elif [[ $OSTYPE == darwin* ]]; then
alias o=open
alias ov="open -R" # Reveal file in finder
fi
