# DESC: Recharge qwen3-coder:30b pour Cline. Noita peut tourner en même temps.
# USAGE: launch_cline
# EXAMPLE: launch_cline
# EXAMPLE: help launch_cline
launch_cline() {
  systemctl --user stop ollama-light.service
  systemctl start ollama.service
  systemctl --user start ollama-francais.service
  printf 'Chargement de qwen3-coder:30b pour Cline…\n'
  curl -fsS -m 600 http://127.0.0.1:11434/api/chat \
    -H 'Content-Type: application/json' \
    -d '{"model":"qwen3-coder:30b","stream":false,"keep_alive":-1,"messages":[{"role":"user","content":"ok"}],"options":{"num_predict":1,"num_ctx":32768}}' \
    >/dev/null
  ollama ps
  printf 'Ollama est prêt. Noita se lance avec noita, le modèle reste chargé.\n'
  return 0
}

# Même action que launch_cline. Le nom load_cline recharge le modèle.
load_cline() {
  launch_cline
}
