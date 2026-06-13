---
name: sincronizar-status
description: >-
  Atualiza o registry relendo o status.md de cada instância registrada. Use quando o
  usuário disser "sincronizar", "atualizar o registry", "puxar os status", "os dados
  estão velhos", "/sincronizar-status", ou antes de um panorama quando algo parece
  desatualizado. É a ponte entre as instâncias isoladas e a visão do QG.
---

# /sincronizar-status — atualizar o registry

É aqui que o isolamento vira prática: o QG lê **só** o `status.md` de cada instância,
nada mais, e copia esses campos pro registry.

## Workflow
1. Para cada instância em `clientes/registry.md`, ir ao caminho/repo dela e ler
   **apenas** o `status.md`.
2. Atualizar o bloco daquela instância no registry com os campos do status (fase,
   último entregável, próximo passo, bloqueios, atualizado em).
3. Se uma instância estiver inacessível, marcar no registry "status indisponível" com a
   data — não apagar o bloco, não travar o resto.

## Regras que protegem o sistema
- **Só `status.md`.** Nunca abrir `_memoria/`, `dados/` ou `saidas/` de uma instância.
  Essa é a regra cardinal do QG.
- À prova de falha: uma instância offline não pode impedir sincronizar as outras.
