() {
  local codex_home=${CODEX_HOME:-${HOME}/.codex}
  [[ -d $codex_home ]] || return 0

  local file="AGENTS.md"
  my_link "${module_dir}/${file}" "${codex_home}/${file}"
}
