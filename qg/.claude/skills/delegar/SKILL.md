---
name: delegar
description: >-
  Quebra uma tarefa complexa de agência em subagentes especialistas (o pantheon) e
  sintetiza o resultado. Use quando a tarefa for grande/multi-etapa e o usuário disser
  "delegar", "monta um time pra isso", "usa os especialistas", "quebra essa tarefa",
  "/delegar". É o cérebro multi-agente do QG — roda com subagentes nativos do host.
---

# /delegar — orquestração multi-agente (o "Hermes" do QG)

Pega uma tarefa complexa **de nível de agência** e a executa com um time de
especialistas, em vez de uma resposta monolítica. Tudo com subagentes do próprio host
(Claude Code/Codex) — sem runtime externo, sem processo em pé.

## Workflow
1. Confirmar que a tarefa justifica delegar (complexa, multi-etapa). Tarefa simples não
   vale o custo de spawnar agentes — responder direto.
2. Ler `_memoria/pantheon.md` pra saber quais personas existem.
3. Quebrar a tarefa: definir o que cada especialista faz, com escopo e contexto próprios.
4. Spawnar os subagentes (quando o host suportar). Cada um devolve um **artefato
   verificável** (arquivo, texto, lista) — nada de "confia em mim".
5. O Revisor checa qualidade e aderência ao briefing antes de fechar (porta de qualidade).
6. Sintetizar os artefatos num resultado único e mostrar ao usuário.

## Regras que protegem o sistema
- **À prova de falha:** se o host não tiver subagentes, executar as etapas em série você
  mesmo. Degrada a paralelização, não quebra a tarefa.
- **Consciência de custo:** cada subagente custa tokens. Quebrar só o necessário.
- **Se a tarefa for de um cliente**, isso é trabalho de instância — usar `/rotear`, não
  `/delegar` no QG. O QG delega tarefa **de agência**, não produção de cliente.
