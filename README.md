# stack

Dá a cada projeto um comando curto, com prefixo próprio, que repassa tudo para o
script `appDev` (ou `app`) da raiz do projeto. Funciona de qualquer pasta.

```bash
git clone git@github.com:vitortrack/stack.git && cd stack
bash install.sh install stack ~/Documentos/projects/detrorjweb

stack restart api        # = ./appDev restart api, rodado na raiz do projeto
stack logs --tail=50 worker
stack status
```

| Comando | O que faz |
|---|---|
| `bash install.sh install <prefixo> [pasta]` | Cria `~/.local/bin/<prefixo>` apontando para o `appDev`/`app` da pasta (padrão: a pasta atual) e o autocomplete |
| `bash install.sh uninstall <prefixo>` | Remove o comando e o autocomplete (só os criados por este instalador) |

- Um prefixo por projeto: `stack` para o De Olho na Rota; outro projeto usa outro prefixo.
- O instalador recusa um prefixo que já seja comando do sistema.
- O autocomplete lista os comandos que o próprio `appDev help` mostra, então acompanha o script sem reinstalar.
- Requisitos: Bash e `~/.local/bin` no `PATH`.
