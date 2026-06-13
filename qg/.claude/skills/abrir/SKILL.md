---
name: abrir
description: >-
  Abre a sessão do QG carregando o registry do portfólio e devolvendo um panorama
  curto de todas as instâncias. Use no começo de qualquer sessão no QG, ou quando o
  usuário disser "abrir", "bom dia", "como estão os clientes", "me dá o panorama",
  "/abrir". Vale rodar sempre, pra orquestrar com a visão atual e não no escuro.
---

# /abrir — abertura do QG
1. Ler `clientes/registry.md` e `_memoria/agencia.md`.
2. Se o registry estiver vazio, avisar e sugerir `/registrar-instancia`. Parar.
3. Devolver um panorama de até 6 linhas: quantas instâncias ativas, quais estão em
   andamento, e principalmente **quem precisa de atenção** (bloqueio ou status velho).
4. Terminar com: "O que vamos orquestrar?".

## Regra
Se algum status parecer desatualizado, sugerir `/sincronizar-status` antes de decidir.
