# Tavão Old Games

Fliperama retrô com tela LCD (120×72) e abertura animada. Seis jogos, todos com nomes e desenhos próprios:

- **Cobrinha**
- **Patrulha Estelar**: nave
- **Blocos**: peças que caem
- **Corrida**
- **Rio Rasante**: avião sobre o rio
- **Dino Pulo**

Joga-se só pelo teclado. Os recordes ficam salvos no próprio navegador/aplicativo.

## Jogar no navegador

Abra `fliperama.html`. É um arquivo único, sem dependências.

## Aplicativo para Windows e Linux

```bash
./empacotar.sh
```

Gera em `dist/`:
- `TavaoOldGames-windows.zip`: descompacte e rode `TavaoOldGames.exe`
- `TavaoOldGames-linux.tar.gz`: descompacte e rode `./TavaoOldGames`

Na primeira vez, o script baixa o Electron do GitHub e guarda em `.cache/`. Ele precisa de `zip` e `unzip`; no NixOS, rode `nix-shell -p zip unzip --run ./empacotar.sh`.

## Estrutura

| Arquivo | Conteúdo |
|---|---|
| `fliperama.html` | O jogo (fonte única) |
| `app/main.js`, `app/package.json`, `app/icon.png` | Casca Electron do aplicativo |
| `app/index.html` | Gerado pelo `empacotar.sh` a partir de `fliperama.html` |
| `empacotar.sh` | Gera os pacotes Windows/Linux |
