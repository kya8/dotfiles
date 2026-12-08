() {
  # Only when vim is installed.
  (( $+commands[vim] )) || return 0
  my_link "${module_dir}/vimrc" "${HOME}/.vimrc"
}
