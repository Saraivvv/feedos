---
name: panorama
description: >-
  Monta a visão geral (Mission Control) de todo o portfólio a partir do registry:
  fase, próximo passo e bloqueios de cada instância, destacando quem precisa de
  atenção. Use quando o usuário disser "panorama", "visão geral", "como está tudo",
  "status dos clientes", "mission control", "/panorama". É a leitura central do QG.
---

# /panorama — visão geral do portfólio

Apresenta o estado de todas as instâncias de forma escaneável. É também o dado que um
dashboard futuro vai consumir — por isso mantenha a apresentação consistente.

## Workflow
1. Ler `clientes/registry.md`. Se vier sinal de que está velho, oferecer rodar
   `/sincronizar-status` antes.
2. Apresentar, por instância: nome, fase, próximo passo, bloqueio (se houver).
3. Abrir com um topo de **prioridade**: o que precisa de atenção primeiro — bloqueios
   e status parados há mais tempo vêm no topo, o resto embaixo.

## Regra
O QG só usa o que está no registry (que vem do `status.md` de cada instância). Nunca
inventar progresso nem abrir a memória de uma instância pra "completar" o panorama.
