#!/bin/bash
# Dragon City Legacy - inicio en macOS (usa Ruffle en lugar del plugin de Flash)
# Por defecto NO pide contraseña: abre Chrome con una regla que redirige los dominios del juego a este Mac.
# Para usar el modo antiguo (edita /etc/hosts con sudo y sirve para cualquier navegador): ./iniciar_mac.command --sudo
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

URL="http://static.socialpointgames.com/"

if [ "$1" = "--sudo" ]; then
  ( for _ in $(seq 1 60); do
      curl -s -o /dev/null http://127.0.0.1/ 2>/dev/null && { open "$URL"; exit 0; }
      sleep 1
    done ) &
  echo "[+] Se pedirá tu contraseña de Mac (para editar /etc/hosts)."
  exec sudo ./.venv/bin/python "Dragon City.py"
fi

CHROME=""
for c in "/Applications/Google Chrome.app" "$HOME/Applications/Google Chrome.app" \
         "/Applications/Chromium.app" "/Applications/Brave Browser.app" "/Applications/Microsoft Edge.app"; do
  [ -d "$c" ] && { CHROME="$c"; break; }
done
if [ -z "$CHROME" ]; then
  echo "[!] No encontré Chrome/Chromium/Brave/Edge. Instala Google Chrome o usa: ./iniciar_mac.command --sudo"
  read -r -p "Pulsa Enter para salir..."; exit 1
fi

PORT=8080  # macOS no deja usar el puerto 80 sin sudo
RULES="MAP static.socialpointgames.com 127.0.0.1:$PORT, MAP sp-translations.socialpointgames.com 127.0.0.1:$PORT, MAP ajax.googleapis.com 127.0.0.1:$PORT, MAP api.omniata.com 127.0.0.1:$PORT, MAP graph.facebook.com 127.0.0.1:$PORT, MAP www.google-analytics.com 127.0.0.1:$PORT, MAP ssl.google-analytics.com 127.0.0.1:$PORT, MAP google-analytics.com 127.0.0.1:$PORT"

( for _ in $(seq 1 60); do
    if curl -s -o /dev/null "http://127.0.0.1:$PORT/" 2>/dev/null; then
      open -na "$CHROME" --args --user-data-dir="$PWD/.perfil-navegador" \
        --host-resolver-rules="$RULES" --disable-features=HttpsUpgrades,HttpsFirstBalancedModeAutoEnable --no-first-run --no-default-browser-check "$URL"
      exit 0
    fi
    sleep 1
  done
  echo "[!] El servidor no arrancó (¿puerto $PORT ocupado?)." ) &

echo "[+] Iniciando servidor (cierra esta ventana o pulsa Ctrl+C para salir)..."
DC_SIN_HOSTS=1 DC_PORT=$PORT exec ./.venv/bin/python "Dragon City.py"
