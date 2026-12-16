() {
  local codex_home=${CODEX_HOME:-${HOME}/.codex}
  [[ -d $codex_home ]] || return 0

  local dir="agents"
  local file="AGENTS.md"
  my_link "${module_dir}/${dir}" "${config_dir}/${dir}"
  my_link "${config_dir}/${dir}/${file}" "${codex_home}/${file}"
}
