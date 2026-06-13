---
name: instalar
description: >-
  Instala o FeedOS num negócio: conduz uma entrevista curta de descoberta e
  preenche a memória (_memoria/empresa.md, voz.md, foco.md), a identidade visual
  (identidade/marca.md) e o status.md. Use SEMPRE que o usuário acabou de clonar
  o núcleo, abrir uma instância nova, ou disser "instalar", "configurar", "setup",
  "primeiro uso", "começar do zero" ou "/instalar" — mesmo que não use a palavra
  "instalar" explicitamente, se a memória ainda está vazia, é esta skill.
---

# /instalar — setup inicial da instância

O objetivo é deixar a instância pronta pra operar **um** negócio. É uma conversa
de descoberta, não um formulário: uma pergunta por vez, em linguagem humana. Dura
uns 5 a 7 minutos. Um setup feito com calma aqui economiza retrabalho em toda
sessão futura, porque é o que vai abastecer a memória que o kernel lê no início.

## Antes de começar
Conferir se `_memoria/empresa.md` já tem conteúdo real (não só placeholders). Se
tiver, esta instância já foi instalada — perguntar se é pra **complementar** ou
**recomeçar do zero**, e respeitar a escolha. Nunca sobrescrever memória sem confirmar.

## A entrevista
Fazer uma pergunta de cada vez e usar a resposta pra puxar a próxima. Cobrir:

1. **Negócio** — nome e o que faz, em uma frase.
2. **Clientes dele** — pra quem esse negócio vende.
3. **Equipe e ferramentas** — quem toca, o que usam.
4. **Voz** — pedir um exemplo real de texto que o negócio já publicou. É a melhor
   forma de calibrar tom; melhor que adjetivos soltos.
5. **Anti-voz** — o que dá ranço, o que nunca pode aparecer na escrita.
6. **Foco agora** — qual o gargalo ou a prioridade do momento.
7. **Identidade visual** — cores, fontes, logo (ou pular se não tiver à mão).

## O que preencher
Com o que veio da conversa, escrever:
- `_memoria/empresa.md` — negócio, clientes, equipe, ferramentas, entregas.
- `_memoria/voz.md` — tom, o que evitar, e o exemplo real colado.
- `_memoria/foco.md` — fase e prioridade atual.
- `identidade/marca.md` — só se o usuário deu os dados; senão, deixar o placeholder e avisar.
- `status.md` — inicializar com a fase "onboarding" e a data de hoje.

## Regras que protegem o sistema
- **Não inventar dado.** Resposta vaga vira um placeholder claro (ex: "_a definir_"),
  nunca um chute. A memória precisa ser confiável porque tudo se apoia nela.
- **Tocar só na INSTÂNCIA.** Editar apenas `_memoria/`, `identidade/`, `status.md`.
  Nunca reescrever skills do núcleo nem o manifest — isso é responsabilidade do update.
- **Manter CLAUDE.md e AGENTS.md idênticos.** Se precisar registrar algo no kernel,
  escrever nos dois. Eles têm que andar juntos pra rodar igual no Claude Code e no Codex.
- Ao final, devolver um resumo de 3 linhas do que ficou registrado e sugerir `/salvar`.
