# FeedOS QG — manifest (núcleo vs QG)

> O `/atualizar-sistema` só sobrescreve o que está em NÚCLEO. Nunca toca no QG.

## NÚCLEO (vem do feedos-core, atualizável)
- CLAUDE.md
- AGENTS.md
- README.md
- feedos.manifest.md
- .claude/skills/   (exceto .claude/skills/local/)

## QG (deste orquestrador, nunca sobrescrito)
- _memoria/
- clientes/
- inbox/
- .claude/skills/local/

## Regra
Qualquer caminho não listado como NÚCLEO é tratado como QG e preservado. Na dúvida, não toca.
