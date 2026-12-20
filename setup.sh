#!/bin/zsh

# This script was originally written in strict POSIX sh and later switched to
# zsh; however, the existing code was not immediately converted to idiomatic
# zsh. For now, new or modified sections are written in zsh, though the
# remaining portions are not being actively converted.

if (( $zsh_eval_context[(I)file] )) ; then
  echo >&2 "This script should not be sourced."
  return 2
fi

set -eo pipefail

csi=$(printf '\033[')
# shellcheck disable=SC2034
if [ -t 1 ] ; then
  reset="${csi}0m"
  intense="${csi}1m"
  bold=${intense}

  red="${csi}31m"
  redi="${csi}1;31m"
  green="${csi}32m"
  greeni="${csi}1;32m"
  yellow="${csi}33m"
  yellowi="${csi}1;33m"
  blue="${csi}34m"
  bluei="${csi}1;34m"
  magenta="${csi}35m"
  magentai="${csi}1;35m"
  cyan="${csi}36m"
  cyani="${csi}1;36m"
  default="${csi}39m" # reset fg color
  defaulti="${csi}1;39m"

  gray="${csi}38;5;245m"
  grayi="${csi}1;38;5;245m"
  orange="${csi}38;5;202m"
  orangei="${csi}1;38;5;202m"
  yg="${csi}38;5;154m" # yellow-green
  ygi="${csi}1;38;5;154m"

  underline="${csi}4m"
  ubold="${csi}1;4m"
fi

# Check OS
os_type=$(uname -s)
case "${os_type}" in
  Linux*)
    os_type=linux
    # shellcheck disable=SC1091
    {
      [ -r "/etc/os-release" ] && source "/etc/os-release" \
        && os_ver=${FANCY_NAME:-${PRETTY_NAME}}
    }
  os_id="$ID"
  [ -n "$ANSI_COLOR" ] && [ -t 1 ] && [ -n "$os_ver" ] \
    && os_ver="${csi}${ANSI_COLOR}m${os_ver}${reset}"
  [ -z "$os_ver" ] && os_ver="Unknown version"
  ;;
Darwin*)
  os_type=macos
  os_id=macos
  os_ver=$(=sw_vers -productVersion) || os_ver="Unknown version"
  ;;
FreeBSD)
  os_type=freebsd
  os_id=freebsd
  os_ver=$(freebsd-version) || os_ver="Unknown version"
  ;;
#     CYGWIN_NT*)
  #         os_type=cygwin
  #         ;;
#     MINGW*)
  #         os_type=mingw
  #         ;;
*)
  echo "Unsupported system: ${os_type}"
  exit 1
  ;;
esac
os_arch=$(uname -m)

force=0 # Overwrite existing symlinks
check_sm=1
dry=0
verbosity=0
cache_only=0

typeset -r base_name="${0##*/}"
usage() {
  echo "${ubold}Usage:${reset} ${bold}${base_name}${reset} [OPTIONS]"
  echo
  echo "${ubold}Options:${reset}"
  echo "  ${bold}-f, --force${reset}            Force overwrite symlinks"
  echo "  ${bold}-s, --skip-submodules${reset}  Skip checking submodules"
  echo "  ${bold}-c, --cache${reset}            Update cache only"
  echo "  ${bold}-n, --dry-run${reset}          Only show what would be done"
  echo "  ${bold}-h, --help${reset}             Show this help message"
}

has_cmd() {
  command -v "$1" >/dev/null 2>&1
}

while [ $# -gt 0 ]; do
  case "$1" in
    -f|--force)
      force=1 ;;
    -s|--skip-submodules)
      check_sm=0 ;;
    -n|--dry-run)
      dry=1 ;;
    -c|--cache)
      cache_only=1 ;;
    -v)
      verbosity=$(( verbosity + 1)) ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      echo >&2 "Invalid option: $1"
      exit 2
      ;;
    *)
      echo >&2 "Invalid argument: $1"
      exit 2
      ;;
  esac
  shift
done

leader="${grayi}---${reset}"
if [ "${dry}" = 0 ]; then
  leader_run="$leader"
else
  leader_run="${grayi}*** Dry run:${reset}"
  header="${grayi}Dry run:${reset} "
fi

echo "${leader} OS type: ${cyani}${os_type}${reset} ${os_ver}"

if has_cmd git ; then
  dotfiles=$(git -C "$(dirname -- "$0")" rev-parse --show-toplevel)
else
  dotfiles=$(dirname -- "$0")
fi

echo "${leader} Using dotfiles repo: ${yg}${ubold}${(D)dotfiles}${reset}"

# Some configuration files hard-code ~/.dotfiles
if [[ "${dotfiles:A}" != "${HOME}/.dotfiles" ]]; then
  echo "${redi}Warning:${reset} dotfiles directory other than ~/.dotfiles is not supported!"
fi

do_cache_update() {
  local -r cache="${dotfiles}/local/cache"
  echo "${leader_run} Updating local cache file ${ubold}${(D)cache}${reset}..."
  if [ "$dry" = 0 ]; then
    local -a cache_vars=(os_type os_id os_arch)
    # Additional cache vars. We might want to move these into modules
    if has_cmd go ; then
      local -r gopath="$(go env GOPATH)"
      local -r gobin="$(go env GOBIN)"
      cache_vars+=(gopath gobin)
    fi
    #
    source "${dotfiles}/utils/update_cache.zsh"
    update_cache "$cache" "${cache_vars[@]}" && echo "${leader} Cache file updated"
  fi
}

if [[ $cache_only == 1 ]]; then
  do_cache_update
  exit
fi

if [ "$check_sm" = 1 ]; then
  if has_cmd git ; then
    echo "${leader_run} Checking git submodules..."
    [ "$dry" = 0 ] && git -C "$dotfiles" submodule update --init --recursive
  else
    echo "${leader} Git was not found. Skipping submodule check."
  fi
fi

my_link() {
  # -e returns false for dangling symlinks
  if [ -e "$2" ] && [ "$force" = 0 ]; then
    if [ -L "$2" ]; then
      color="$magentai"
      id_entry="link:"
    elif [ -d "$2" ]; then
      color="$bluei"
      id_entry="dir :"
    else
      color="$intense"
      id_entry="file:"
    fi
    echo "${yellow}Skipping existing ${id_entry}${reset} ${color}${(D)2}${reset}"
    return 0
  else
    if [ -d "$1" ]; then
      color="$blue"
    else
      color="$default"
    fi
    if [ -e "$2" ]; then
      echo "${header}${orangei}Overwriting link${reset} ${magentai}${(D)2}${default} -> ${color}${(D)1}${reset}"
    else
      echo "${header}${green}Linking${reset} ${magentai}${(D)2}${default} -> ${color}${(D)1}${reset}"
    fi
    if [ "$dry" = 0 ]; then
      =ln -sfn "$1" "$2"
      # `-n' is not standard, but supported on GNU and BSD variants of ln
    else
      return 0
    fi
  fi
}

supported_os=(linux macos freebsd)

link_dir() {
  local src os
  for src in "$1"/*(N); do
    pkg="${src##*/}"
    skip=0
    has_suffix=0
    for os in "${supported_os[@]}"; do
      pkg_name="${pkg%."${os}"}"
      if [ "$pkg_name" != "$pkg" ] ; then
        has_suffix=1
        if [ "$os" != "$os_type" ]; then
          echo "${yellow}Skipping ${grayi}${pkg}${reset}"
          skip=1
        fi
        break;
      fi
    done
    # Skip non-specific entry if os-specific entry is present
    if [ ${has_suffix} = 0 ] && [ -e "${src}.${os_type}" ]; then
      echo "${yellow}Skipping ${grayi}${pkg}${reset}"
      skip=1
    fi
    [ "$skip" = 1 ] && continue
    my_link "$src" "$2/$pkg_name"
  done
}

#my_link "${dotfiles}/zsh" "${HOME}/.zsh"
my_link "${dotfiles}/zsh/zshrc" "${HOME}/.zshrc"

config_dir=${XDG_CONFIG_HOME:-${HOME}/.config}
=mkdir -p "$config_dir"
echo "${leader_run} Linking configs in ${ubold}${blue}${(D)config_dir}${reset}..."
config_src=${dotfiles}/config
[ -d "${config_src}" ] && link_dir "$config_src" "$config_dir"

# run setup modules
for module in ${dotfiles}/modules/*(N/) ; do
  module_name=${module:t}
  module_dir=${module:a}
  echo ${leader_run} Setup module ${bluei}${module_name}${reset}...
  cd -- "$module"
  [[ $dry = 0 ]] && source ./setup.zsh
done
cd "$dotfiles"

do_cache_update

echo "${leader} ${greeni}Setup done!${reset}"

# vim: ft=zsh
