---
name: atualizar-memoria
description: >-
  Reconcilia a memória da instância (_memoria/) com o estado real do trabalho,
  pra ela não ficar desatualizada conforme o negócio evolui. Use quando o usuário
  disser "atualizar memória", "varrer o projeto", "reconciliar", "a memória tá
  desatualizada", "registra o que mudou" ou "/atualizar-memoria". Vale rodar de
  tempos em tempos, porque memória velha faz o agente trabalhar com premissa errada.
---

# /atualizar-memoria — reconciliar contexto

Diferente do `/atualizar-sistema` (que mexe no núcleo), esta skill cuida da memória
**da instância**. Ela mantém o que o kernel lê no início alinhado com a realidade.

## Workflow
1. Levantar o estado real do workspace: o que existe em `saidas/`, o que entrou em
   `dados/`, decisões recentes da conversa, mudanças de foco.
2. Comparar com o que está em `_memoria/` e montar uma lista **curta** de ajustes
   propostos (o que mudou, o que está obsoleto, o que falta).
3. Mostrar a lista ao usuário e aplicar só o que ele aprovar.
4. Editar de forma cirúrgica — linha a linha, no arquivo certo (`empresa.md`,
   `voz.md` ou `foco.md`). Não reformatar nem reescrever o arquivo inteiro.

## Regras que protegem o sistema
- **Só registrar o que tem evidência** no workspace ou na conversa. Não inventar
  progresso nem inferir além do que dá pra ver.
- **Atualizar, não apagar.** Contexto antigo que ainda vale permanece; só some o
  que comprovadamente ficou obsoleto, e com o aval do usuário.
- Se a memória estiver crescendo demais, sugerir resumir as partes antigas em vez
  de só acumular — memória enxuta é o que mantém o início de sessão rápido e focado.
