popn() {
    local n=${1:-0}
    if ! is_digits "$n" ; then
        echo >&2 "Usage: $0 [NUM]"
        return 2
    fi

    if (( n > 0 )); then
        dirstack=("${(@)dirstack[((n+1)),-1]}")
    fi
    popd
}

alias pn=popn
alias p=popd

up_dir() {
    local n=${1:-1}
    if ! is_digits "$n" || (( n < 1 )) || (( n > 256 )); then
        echo >&2 "Usage: $0 [NUM]"
        return 2
    fi

    local arg=
    while (( n-- > 0 )); do
        [ -z "$arg" ] && arg=.. || arg="${arg}/.."
    done

    printf "%s\n" "${arg:a}"
    cd -- "$arg"
}

alias ud=up_dir
