---
name: rotear
description: >-
  Decide a quem pertence um pedido: a qual instância de cliente, à instância da Feed,
  ou se é tarefa de agência (cross-cliente) que fica no próprio QG. Use quando o pedido
  do usuário não é claramente de uma instância só, ou quando ele disser "de quem é
  isso", "onde isso roda", "manda pro cliente certo", "/rotear". Roteia, não executa.
---

# /rotear — para onde vai a tarefa

O QG não executa trabalho de instância; ele decide o destino. Rotear certo é o que
mantém o trabalho dentro da instância isolada correta.

## Workflow
1. Ler o pedido e o `registry.md`. Identificar de qual negócio é.
2. Decidir o destino:
   - **De um cliente específico** → indicar que a tarefa deve rodar **dentro da
     instância daquele cliente** (abrir aquela pasta no Claude Code/Codex e executar lá),
     porque é lá que vivem a memória e a identidade certas.
   - **Da Feed** → instância da Feed.
   - **De agência (cross-cliente)** — ex: comparar desempenho entre clientes, planejar
     capacidade → fica no QG, e aí cabe `/delegar` se for complexa.
3. Se ambíguo, perguntar de qual negócio é antes de seguir. Nunca chutar o destino.

## Regra
Tarefa de produção de cliente **nunca** é executada no QG (o QG não tem a identidade
nem a voz daquele cliente). O QG aponta o caminho; a execução acontece na instância.
