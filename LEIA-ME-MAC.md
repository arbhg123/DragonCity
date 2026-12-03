# Dragon City Legacy no Mac (com Ruffle)

No Mac não existe o launcher `.exe` nem o plugin do Flash. Em vez disso, o jogo roda no navegador
com o **Ruffle**, um emulador de Flash que já vem dentro do projeto (`assets/ruffle/`).
Funciona em Macs Intel e Apple Silicon (M1/M2/M3/M4).

## 1. Instalar o Python 3 (só uma vez)

Baixe e instale o Python 3 em https://www.python.org/downloads/macos/
Para conferir, abra o **Terminal** e rode:

```
python3 --version
```

## 2. Baixar o jogo

1. Baixe o repositório (botão verde **Code → Download ZIP** no GitHub) e extraia numa pasta,
   por exemplo `~/DragonCity`.
2. Se você recebeu o pacote `dragoncity-mac.zip`, extraia o conteúdo **por cima** dessa pasta
   e aceite substituir os arquivos.

## 3. Liberar o script de início (só uma vez)

No Terminal:

```
cd ~/DragonCity
chmod +x iniciar_mac.command
xattr -d com.apple.quarantine iniciar_mac.command 2>/dev/null
```

## 4. Jogar

Dê dois cliques em **`iniciar_mac.command`** (ou rode `./iniciar_mac.command` no Terminal).

- Na primeira vez, ele prepara o ambiente do Python, o que leva cerca de 1 minuto.
- **Não pede senha.** Ele abre uma janela separada do Google Chrome (ou Chromium, Brave ou Edge)
  já configurada para redirecionar os endereços do jogo para o seu Mac, em
  **http://static.socialpointgames.com/**. O seu Chrome normal e o `/etc/hosts` não são alterados.
- Para fechar, feche a janela do Terminal ou aperte **Ctrl+C** nele.

**Modo com senha (qualquer navegador, inclusive Safari):** `./iniciar_mac.command --sudo`.
Esse modo edita o `/etc/hosts` (por isso pede a senha do Mac) e restaura o arquivo ao fechar.

## Problemas comuns

**O Chrome mostra "A conexão não é segura" / tenta abrir em https.**
Clique em "Continuar para o site". O servidor local só fala `http`. O Safari também funciona.

**"Porta 8080 ocupada" (ou 80 no modo --sudo).**
Veja o que está usando a porta e feche o programa:
```
lsof -i :8080
```

**O jogo fica lento.**
O Ruffle usa a placa de vídeo. No Chrome, confira se a "Aceleração de hardware" está ligada
em Configurações → Sistema.

**O hosts ficou com as entradas depois de um travamento.**
Abra o servidor e feche de novo com Ctrl+C. Ou edite manualmente com `sudo nano /etc/hosts`
e apague o bloco entre as linhas `# --- Dragon City Flash ---`.

## Limitações conhecidas

O Ruffle ainda não implementa 100% do Flash. O jogo carrega, mostra a ilha e responde a cliques,
mas algumas telas ou animações podem falhar. Se algo travar, abra o console do navegador
(Cmd+Option+J no Chrome) e guarde as mensagens para reportar.
