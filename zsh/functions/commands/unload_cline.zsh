# DESC: Décharge qwen3-coder:30b et libère la carte graphique pour jouer, par exemple à Noita.
# USAGE: unload_cline
# EXAMPLE: unload_cline
# EXAMPLE: help unload_cline
unload_cline() {
  ollama stop qwen3-coder:30b
  ollama ps
  printf 'Modèle déchargé. À utiliser si Noita saccade encore avec le modèle chargé.\n'
  printf 'Pour revenir au travail Cline / VS Code : launch_cline\n'
}
