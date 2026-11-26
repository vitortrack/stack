# stack

Um comando só, `stack`, que roda o script `appDev` (ou `app`) do projeto em que você está.
Ele procura o script na pasta atual e nas de cima, então funciona de qualquer subpasta do projeto.

## Instalar

```bash
git clone git@github.com:vitortrack/stack.git ~/Documentos/projects/stack
bash ~/Documentos/projects/stack/install.sh
```

Abra um terminal novo para o autocomplete. Para atualizar, basta `git pull` na pasta (o comando é um link
para o script do repositório). Para remover: `bash install.sh uninstall`.

## Usar

```bash
cd ~/Documentos/projects/detrorjweb
stack                    # menu com os comandos do projeto e o que cada um faz
stack restart api        # = ./appDev restart api, rodado na raiz do projeto
stack logs --tail=50 worker
stack re<Tab>            # autocomplete: restart rebuild
```

- O menu e o autocomplete leem a lista do próprio `appDev help` (linhas `  comando   descrição` antes de
  `Opções:`), então acompanham o script de cada projeto sem reinstalar.
- No menu, escolha o número e digite os argumentos (ex.: `api`) ou Enter para nenhum.
- Requisitos: Bash, `bash-completion` e `~/.local/bin` no `PATH`.
