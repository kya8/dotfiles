if has_cmd rex && [ -d "${my_fpath_local}" ]; then
  regenerate_rex_completions() {
    echo "Generating completions for rex..."
    rex completion zsh > "${my_fpath_local}/_rex"
  }

  if ! (( ${+_comps[rex]} )); then
    regenerate_rex_completions
  fi
fi
