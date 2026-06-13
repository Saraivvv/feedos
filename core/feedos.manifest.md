# FeedOS — manifest (núcleo vs instância)

> O `/atualizar-sistema` lê este arquivo. Ele só sobrescreve o que está em NÚCLEO.
> Nunca toca no que está em INSTÂNCIA.

## NÚCLEO (vem do feedos-core, atualizável)
- CLAUDE.md
- AGENTS.md
- README.md
- feedos.manifest.md
- .claude/skills/   (exceto .claude/skills/local/)

## INSTÂNCIA (deste negócio, nunca sobrescrito)
- _memoria/
- identidade/
- dados/
- saidas/
- status.md
- .claude/skills/local/

## Regra
Na atualização, qualquer caminho não listado explicitamente em NÚCLEO é tratado como
INSTÂNCIA por padrão — ou seja, preservado. O update é conservador: na dúvida, não toca.
