---
name: abrir
description: >-
  Abre a sessão de trabalho carregando a memória do negócio e devolvendo um
  resumo curto de onde as coisas estão. Use no começo de qualquer sessão, ou
  quando o usuário disser "abrir", "bom dia", "vamos trabalhar", "o que temos
  pra hoje", "me atualiza" ou "/abrir". É barata e vale a pena rodar sempre que
  a conversa parece estar começando do zero, pra não trabalhar sem contexto.
---

# /abrir — abertura de sessão

Garante que o trabalho começa com o contexto certo carregado, em vez de o agente
agir no escuro. É o espelho do `/fechar`.

## Workflow
1. Ler `_memoria/empresa.md`, `_memoria/voz.md`, `_memoria/foco.md` e o `status.md`.
   Conferir só a existência de `identidade/marca.md` (não precisa carregar inteiro agora).
2. Se a memória estiver vazia ou só com placeholders, não fingir contexto: avisar
   que a instância ainda não foi instalada e sugerir rodar `/instalar`. Parar aqui.
3. Se estiver preenchida, devolver um resumo de no máximo 5 linhas:
   - que negócio é, em uma frase
   - o foco atual (do `foco.md`/`status.md`)
   - um lembrete de uma linha sobre o tom de voz
   - terminar com: "O que vamos fazer hoje?"

## Regra
Resumo é resumo: não despejar o conteúdo dos arquivos de volta na tela. O usuário
quer saber onde parou, não reler a própria memória.
