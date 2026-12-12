() {
  [[ -n $NIX_PROFILES ]] && return
  local file="${HOME}/.nix-profile/etc/profile.d/nix.sh"
  if [[ -e $file ]]; then
    . "$file"
  fi
}
