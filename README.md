# FeedOS

Sistema operacional de negócio que roda em cima do Claude Code e do Codex. Cada negócio
(cliente ou a própria agência) vira uma **instância** isolada; um **QG** orquestra todas.

Este repositório contém dois templates e um instalador que coloca os arquivos **na raiz**
do projeto — nunca aninhados numa subpasta (que é o que faz o Claude Code não achar as skills).

## Conteúdo
- `core/` — template de **instância** (um cliente, ou a Feed). Tem o kernel, a memória,
  a identidade, o status e as 7 skills estruturais.
- `qg/` — template do **QG** (orquestrador): lê o status de todas as instâncias, dá o
  panorama, roteia e delega pra subagentes especialistas.
- `scripts/` — instaladores (`install.sh` e `install.ps1`).

## Instalar (resumo)
Abra a pasta do projeto e rode o instalador apontando o template:
- Instância de cliente → `core`
- QG da agência → `qg`

Veja `INSTALL.md` para os três jeitos (via Claude Code, PowerShell ou bash).

## Por que "na raiz"
O Claude Code descobre skills em `.claude/skills/` **na raiz do workspace** (ou global em
`~/.claude/skills/`). Se os arquivos ficam numa subpasta tipo `feedos-core/`, as skills não
são encontradas e `/fechar` vira "Unknown command". O instalador resolve isso colocando tudo
na raiz e mesclando `.claude/skills/`.
