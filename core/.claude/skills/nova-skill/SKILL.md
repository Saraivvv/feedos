---
name: nova-skill
description: >-
  Transforma uma tarefa repetível desta instância numa skill local reutilizável.
  Use quando o usuário disser "criar skill", "automatizar isso", "vira uma skill",
  "transforma em comando", "/nova-skill", OU quando você perceber que uma tarefa
  acabou de ser feita pela segunda/terceira vez do mesmo jeito — nesse caso,
  ofereça criar a skill, porque capturar repetição é como o FeedOS fica mais forte.
---

# /nova-skill — transformar repetição em skill

Esta é a skill da auto-evolução: cada coisa que se repete vira capacidade
permanente da instância. É o que faz o sistema crescer com o uso em vez de
depender de o usuário lembrar como fazia.

## Workflow
1. Confirmar que a tarefa é **repetível** (vai acontecer de novo), não pontual.
   Se for de uma vez só, não vale virar skill.
2. Levantar com o usuário: o que dispara a tarefa, qual a entrada, qual a saída
   esperada, e os passos que foram seguidos (puxar da conversa o que já aconteceu).
3. Criar `.claude/skills/local/<nome>/SKILL.md` com:
   - **frontmatter** `name` + `description`. A description precisa dizer claramente
     **quando** invocar, com as frases-gatilho — sem isso a skill nunca é encontrada,
     e isso vale tanto pro Claude Code quanto pro Codex, que dependem da description
     pra decidir usar a skill.
   - **workflow** em passos no imperativo.
   - **regras** curtas, explicando o porquê quando ajuda.
4. Calibrar o tom e as regras pela `_memoria/voz.md` e pela `_memoria/empresa.md`,
   pra a skill já nascer com a cara do negócio.

## Regra que protege o sistema
Skill de instância vai **sempre** em `.claude/skills/local/`. É o único lugar de
skills que o `/atualizar-sistema` não toca — então o que você cria aqui sobrevive
aos updates do núcleo. Nunca criar skill local fora de `local/`.
