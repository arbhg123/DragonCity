#!/bin/bash
# Dragon City Legacy - inicio en macOS (usa Ruffle en lugar del plugin de Flash)
cd "$(dirname "$0")" || exit 1

if ! command -v python3 >/dev/null 2>&1; then
  echo "[!] Python 3 no está instalado. Descárgalo en https://www.python.org/downloads/macos/"
  read -r -p "Pulsa Enter para salir..."; exit 1
fi

if [ ! -d ".venv" ]; then
  echo "[+] Preparando el entorno de Python (solo la primera vez)..."
  python3 -m venv .venv || exit 1
  ./.venv/bin/pip install --quiet -r requirements.txt || exit 1
fi

# Abre el juego en el navegador cuando el servidor esté listo.
(
  for _ in $(seq 1 60); do
    if curl -s -o /dev/null http://127.0.0.1/ 2>/dev/null; then
      open "http://static.socialpointgames.com/"
      exit 0
    fi
    sleep 1
  done
) &

echo "[+] Se pedirá tu contraseña de Mac (necesaria para editar /etc/hosts y usar el puerto 80)."
sudo ./.venv/bin/python "Dragon City.py"
