---
name: atualizar-sistema
description: >-
  Puxa melhorias do núcleo (feedos-core) pra esta instância SEM tocar nos dados
  dela, respeitando a whitelist do feedos.manifest.md. Use quando o usuário disser
  "atualizar o sistema", "puxar update do núcleo", "tem skill nova no core",
  "sincronizar com o feedos-core" ou "/atualizar-sistema". É o que permite muitas
  instâncias viverem da mesma base sem retrabalho e sem quebrar nenhuma.
---

# /atualizar-sistema — update do núcleo via whitelist

Esta é a skill que torna o modelo "uma instância por cliente" sustentável: você
melhora o núcleo num lugar e propaga pra todas as instâncias, sem nunca arriscar
os dados de cada uma. A regra de ouro do FeedOS (núcleo vs instância) vive aqui.

## Workflow
1. Localizar a fonte do núcleo — o repositório/pasta `feedos-core`. Na primeira vez,
   perguntar o caminho ou a URL e guardar pra próxima.
2. Ler o `feedos.manifest.md` **desta** instância pra saber o que é NÚCLEO.
3. Para cada caminho marcado como NÚCLEO, comparar com a fonte e mostrar ao usuário
   um diff resumido (o que vai mudar, em linguagem clara). Não aplicar nada ainda.
4. Só depois da aprovação, copiar **apenas** os caminhos do NÚCLEO.
5. Garantir que `CLAUDE.md` e `AGENTS.md` continuam idênticos depois do update.

## O que NUNCA pode ser tocado
`_memoria/`, `identidade/`, `dados/`, `saidas/`, `status.md` e
`.claude/skills/local/`. Estes são da instância. Qualquer caminho que não esteja
explicitamente listado como NÚCLEO no manifest é tratado como instância e preservado.

## Regras que protegem o sistema
- **Mostrar antes de mudar.** O usuário sempre vê o diff e aprova. Update silencioso
  é como bug se propaga pra 15 clientes de uma vez.
- **Conservador na dúvida.** Caminho ambíguo? Não toca.
- **À prova de falha.** Se algo der errado no meio (fonte indisponível, conflito),
  parar e relatar — a instância continua funcional como estava. Nunca deixar a
  instância num estado quebrado pela metade.
