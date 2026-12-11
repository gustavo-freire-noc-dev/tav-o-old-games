# Tavão Old Games

Fliperama retrô com tela LCD (120×72) e abertura animada. Nove jogos, todos com nomes e desenhos próprios:

- **Cobrinha**: no Difícil aparecem pedras pelo caminho
- **Patrulha Estelar**: nave
- **Blocos**: peças que caem
- **Corrida**
- **Rio Rasante**: avião sobre o rio
- **Dino Pulo**
- **Caixotes**: o guindaste solta caixas; empurre, complete linhas e não seja esmagado
- **Tavinho**: plataforma; pule nos besouros, bata nos blocos de moeda e chegue à bandeira
- **Tatu Turbo**: corrida veloz com rampas e molas; vire bola para derrubar os inimigos

**Dificuldade:** no menu, use `+`/`−` (ou `X`) para escolher Fácil, Normal ou Difícil. Ela vale para todos os jogos e muda vidas, velocidade e quantidade de inimigos. Cada dificuldade tem o próprio recorde.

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
