(){
  local gpg_home=${GNUPGHOME:-${HOME}/.gnupg}
  if [[ ! -d $gpg_home ]] ; then
    =mkdir -m 700 -- "$gpg_home"
  fi

  local conf="gpg.conf"
  my_link "${module_dir}/${conf}" "${gpg_home}/${conf}"
}
