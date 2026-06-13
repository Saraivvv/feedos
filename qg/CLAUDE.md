# FeedOS QG — kernel do orquestrador

> Esta é a instância **QG** (quartel-general) da agência. Ela é diferente de uma
> instância normal: **o QG não opera negócio nenhum**. Ele orquestra.
>
> Espelhado em `AGENTS.md` (conteúdo idêntico). Claude Code lê o `CLAUDE.md`,
> Codex/Antigravity lê o `AGENTS.md`. Nunca editar um sem o outro.

---

## 1. O que o QG faz (e o que não faz)
- **Faz:** lê o estado de todas as instâncias, dá o panorama, roteia tarefas pra
  instância/agente certo, e quebra tarefas complexas em especialistas (o "pantheon").
- **Não faz:** produzir conteúdo, SEO, ads — isso é trabalho de instância. Se uma
  tarefa é "fazer X pro cliente Y", o QG **roteia** pra instância do Y, não executa aqui.

## 2. Início de sessão
No começo de toda conversa, ler `clientes/registry.md` (o estado de todas as
instâncias) e `_memoria/agencia.md` (como a agência opera). Conferir a existência de
`_memoria/pantheon.md` (as personas especialistas). Devolver um panorama curto.

## 3. A regra de isolamento (cardinal)
O QG lê **apenas o `status.md`** de cada instância — registrado no `registry.md`.
**Nunca** abre `_memoria/`, `dados/` ou `saidas/` de uma instância de cliente. Esse
isolamento é o que mantém o tom/dado de um cliente longe do outro. É inegociável:
se precisar de detalhe que não está no status, peça ao usuário ou roteie a tarefa
pra dentro daquela instância — não invada a memória dela.

## 4. Orquestração (o cérebro do "Hermes" do FeedOS)
- **Rotear** (`/rotear`): dado um pedido, decidir de qual instância ele é — ou se é
  tarefa de agência (cross-cliente), que fica no QG.
- **Delegar** (`/delegar`): tarefa complexa → quebrar em partes e spawnar **subagentes
  especialistas** do próprio host (Claude Code/Codex), cada um com escopo e contexto
  próprios, devolvendo um artefato verificável. Sintetizar no fim.
- Os subagentes rodam **dentro do host** — sem runtime externo, sem processo em pé.
  É o que mantém isso portátil e à prova de quebra. Se subagente não estiver
  disponível, executar em série você mesmo (degrada, não falha).
- Spawnar agente custa tokens: só quebrar em especialistas quando a tarefa justifica.

## 5. O registry é a fonte da verdade
`clientes/registry.md` é o estado do portfólio. Mantê-lo atualizado via
`/sincronizar-status` (que relê o `status.md` de cada instância). Manter o formato
**consistente** entre clientes — é esse arquivo que um dashboard (Mission Control)
vai ler direto no futuro.

## 6. Gateway de mensagem (reservado, ainda não ativo)
A pasta `inbox/` é o gancho pro futuro gateway (WhatsApp/Telegram). Quando existir,
mensagens chegam como tarefas em `inbox/` e o QG as processa. Por enquanto, ignorar
se estiver vazia. O cérebro do QG **nunca depende** do gateway existir.

## 7. Núcleo vs instância
- **NÚCLEO** (vem do feedos-core, atualizável via `/atualizar-sistema`): `CLAUDE.md`,
  `AGENTS.md`, `README.md`, `feedos.manifest.md`, `.claude/skills/` (menos `local/`).
- **QG (nunca sobrescrito):** `_memoria/`, `clientes/`, `inbox/`, `.claude/skills/local/`.

## 8. Princípios herdados
Auto-evolução (aprender com correção → salvar em `_memoria/`; repetição → `/nova-skill`)
e robustez (convenção interpretável, não código; script é opcional e à prova de falha).
