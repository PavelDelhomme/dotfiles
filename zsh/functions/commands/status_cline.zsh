# DESC: Affiche si le modèle Cline est chargé, si le relais tourne, et s'il y a une tâche en cours.
# USAGE: status_cline
# EXAMPLE: status_cline
# EXAMPLE: help status_cline
status_cline() {
  local relay model task
  relay=$(systemctl --user is-active ollama-francais.service 2>/dev/null || printf 'inactif')
  printf 'Relais Cline : %s\n' "$relay"
  printf 'Modèle :\n'
  model=$(ollama ps 2>/dev/null)
  if printf '%s\n' "$model" | grep -q 'qwen3-coder:30b'; then
    printf '%s\n' "$model" | awk 'NR==1 || /qwen3-coder:30b/'
    printf 'qwen3-coder:30b est chargé.\n'
  elif [ -n "$model" ] && printf '%s\n' "$model" | awk 'NR>1 && NF{found=1} END{exit !found}'; then
    printf '%s\n' "$model"
    printf 'Un autre modèle est chargé. Cline attend qwen3-coder:30b.\n'
  else
    printf 'Aucun modèle chargé. launch_cline pour le charger.\n'
  fi
  task=$(pgrep -af 'bin/cline ' 2>/dev/null | grep -v 'pgrep\|status_cline' || true)
  if [ -n "$task" ]; then
    printf 'Tâche Cline en cours :\n%s\n' "$task"
  else
    printf 'Tâche Cline : aucune.\n'
  fi
}
