#!/usr/bin/env bash
# Gera o app "Tavão Old Games" para Windows (.zip) e Linux (.tar.gz) a partir de fliperama.html.
# Uso: ./empacotar.sh     (precisa de internet só na primeira vez, para baixar o Electron)
set -euo pipefail
cd "$(dirname "$0")"
VER=45.5.0
NOME=TavaoOldGames
CACHE=.cache; DIST=dist
mkdir -p "$CACHE" "$DIST"

# 1) página do app: o mesmo jogo, sem fontes da internet (roda offline) e com título próprio
{
  echo '<!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">'
  echo '<meta http-equiv="Content-Security-Policy" content="default-src '\''self'\''; script-src '\''unsafe-inline'\''; style-src '\''unsafe-inline'\''">'
  echo '<style>html,body{margin:0}</style></head><body>'
  sed -e '/fonts.googleapis.com\|fonts.gstatic.com/d' -e 's#<title>.*</title>#<title>Tavão Old Games</title>#' -e '/claude:viewport-fit-sides/d' fliperama.html
  echo '</body></html>'
} > app/index.html

baixar() { # $1 = plataforma
  local f="electron-v$VER-$1.zip"
  [ -s "$CACHE/$f" ] || curl -fL --retry 3 -o "$CACHE/$f" "https://github.com/electron/electron/releases/download/v$VER/$f"
  echo "$CACHE/$f"
}
montar() { # $1 = plataforma, $2 = pasta de saída
  local z; z=$(baixar "$1")
  rm -rf "$DIST/$2"; mkdir -p "$DIST/$2"
  (cd "$DIST/$2" && unzip -q "../../$z")
  rm -f "$DIST/$2/resources/default_app.asar"
  mkdir -p "$DIST/$2/resources/app"; cp app/main.js app/package.json app/index.html app/icon.png "$DIST/$2/resources/app/"
}

# 2) Windows
montar win32-x64 "$NOME-windows"
mv "$DIST/$NOME-windows/electron.exe" "$DIST/$NOME-windows/$NOME.exe"
printf 'Tavão Old Games\r\n\r\nDescompacte a pasta inteira e abra %s.exe.\r\nF11 = tela cheia. Esc = volta ao menu.\r\n' "$NOME" > "$DIST/$NOME-windows/LEIA-ME.txt"
(cd "$DIST" && rm -f "$NOME-windows.zip" && zip -qr9 "$NOME-windows.zip" "$NOME-windows")

# 3) Linux (Ubuntu, Mint, Debian, Fedora…)
montar linux-x64 "$NOME-linux"
mv "$DIST/$NOME-linux/electron" "$DIST/$NOME-linux/tavao-old-games"
cat > "$DIST/$NOME-linux/abrir.sh" <<'SH'
#!/usr/bin/env bash
# Abre o Tavão Old Games. (--no-sandbox: o app só carrega arquivos locais; evita erro de sandbox em algumas distros)
D="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
exec "$D/tavao-old-games" --no-sandbox "$@"
SH
cat > "$DIST/$NOME-linux/instalar.sh" <<'SH'
#!/usr/bin/env bash
# Cria o atalho "Tavão Old Games" no menu de aplicativos (só para o seu usuário).
D="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
mkdir -p ~/.local/share/applications
cat > ~/.local/share/applications/tavao-old-games.desktop <<EOT
[Desktop Entry]
Type=Application
Name=Tavão Old Games
Comment=Cobrinha, Patrulha Estelar, Blocos, Corrida, Rio Rasante e Dino Pulo
Exec="$D/abrir.sh"
Icon=$D/resources/app/icon.png
Terminal=false
Categories=Game;ArcadeGame;
EOT
echo "Atalho criado: procure 'Tavão Old Games' no menu de aplicativos."
SH
chmod +x "$DIST/$NOME-linux/"{abrir.sh,instalar.sh,tavao-old-games}
printf 'Tavão Old Games\n\nExtraia a pasta e rode ./abrir.sh (ou ./instalar.sh para criar o atalho no menu).\nF11 = tela cheia. Esc = volta ao menu.\n' > "$DIST/$NOME-linux/LEIA-ME.txt"
(cd "$DIST" && tar czf "$NOME-linux.tar.gz" "$NOME-linux")

ls -lh "$DIST"/*.zip "$DIST"/*.tar.gz
