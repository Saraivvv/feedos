# Instalar o FeedOS

> Substitua `SEU_USUARIO` pela sua conta do GitHub depois de subir este repo.
> Escolha o template: `core` (instância de cliente/Feed) ou `qg` (orquestrador).

## Jeito 1 — pelo Claude Code (recomendado, funciona em qualquer SO)
Abra a pasta do projeto no Claude Code/Codex e mande esta instrução:

> Instala o FeedOS aqui. Clone `https://github.com/SEU_USUARIO/feedos` numa pasta
> temporária e copie o **conteúdo de `core/`** para a **raiz deste projeto**: suba
> `CLAUDE.md`, `AGENTS.md`, `feedos.manifest.md`, `status.md`, `_memoria/`, `identidade/`,
> `dados/`, `saidas/`, e **mescle** `core/.claude/skills/` dentro do `.claude/skills/` da raiz
> (sem apagar skills que já existam). Não sobrescreva o `README.md` do projeto. Por fim,
> apague a pasta temporária. Depois rode `/instalar`.

Pra instalar o QG, troque `core/` por `qg/` na instrução acima e use uma pasta dedicada
só pro QG (ex: `feedos-qg`).

## Jeito 2 — Windows (PowerShell)
```powershell
git clone https://github.com/SEU_USUARIO/feedos "$env:TEMP\feedos"
powershell -ExecutionPolicy Bypass -File "$env:TEMP\feedos\scripts\install.ps1" core .
Remove-Item -Recurse -Force "$env:TEMP\feedos"
```
Troque `core` por `qg` para instalar o orquestrador.

## Jeito 3 — macOS / Linux / Git Bash
```bash
git clone https://github.com/SEU_USUARIO/feedos /tmp/feedos
bash /tmp/feedos/scripts/install.sh core .
rm -rf /tmp/feedos
```

## Depois de instalar
1. Abra a pasta no Claude Code/Codex (as skills aparecem com `/`).
2. Numa instância: `/instalar` → `/abrir` → trabalho → `/fechar` → `/salvar`.
3. No QG: `/registrar-instancia` (aponta pra pasta da instância) → `/sincronizar-status` → `/panorama`.

## Atualizar (não reinstalar)
Pra trazer melhorias do núcleo sem mexer nos dados da instância, use `/atualizar-sistema`
de dentro da instância — não rode o instalador de novo por cima.
