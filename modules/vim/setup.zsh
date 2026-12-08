() {
  # Only when vim is installed.
  (( $+commands[vim] )) || return 0
  my_link "${${:-vimrc}:a}" "${HOME}/.vimrc"
}
