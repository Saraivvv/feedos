# FeedOS — kernel da instância

> Esta instância opera **um** negócio só (um cliente, ou a própria Feed).
> Tudo aqui é desse negócio. Nada de outro cliente entra nesta pasta.
>
> Este arquivo é espelhado em `AGENTS.md` com conteúdo **idêntico**. O Claude
> Code lê o `CLAUDE.md`; o Codex lê o `AGENTS.md`. Nunca edite um sem o outro —
> o `/instalar` e o `/atualizar-sistema` mantêm os dois em sincronia.

---

## 1. Início de sessão

No começo de toda conversa, ler (quando existirem e estiverem preenchidos):

1. `_memoria/empresa.md` — quem é o negócio, o que faz, quem são os clientes dele
2. `_memoria/voz.md` — tom de voz, estilo, o que evitar
3. `_memoria/foco.md` — prioridade atual, prazos

Para qualquer tarefa visual, ler também `identidade/marca.md`.

Usar o contexto naturalmente. Não listar o que foi lido. A memória descreve **um**
negócio só — se ela começar a inchar, é sinal de resumir, não de carregar mais.

## 2. Skill primeiro

Antes de executar qualquer tarefa, verificar `.claude/skills/`. Se existir uma skill
que casa com o pedido, seguir o `SKILL.md` dela. Se não existir, executar normalmente.

Essa regra vale pra **qualquer agente**: mesmo onde a descoberta automática de skills
funciona diferente (ex: Codex), varrer `.claude/skills/` e seguir o `SKILL.md` que casar.

## 3. Núcleo vs instância (a regra de ouro pra não quebrar)

- **Arquivos do NÚCLEO** — vêm do `feedos-core`, atualizados pelo `/atualizar-sistema`:
  `CLAUDE.md`, `AGENTS.md`, `.claude/skills/` (menos `local/`), `feedos.manifest.md`,
  `README.md`. **Não editar à mão** — mudança aqui se perde no próximo update.
- **Arquivos da INSTÂNCIA** — só deste negócio, o update **nunca** encosta:
  `_memoria/`, `identidade/`, `dados/`, `saidas/`, `status.md`,
  e skills próprias em `.claude/skills/local/`.

A lista canônica está em `feedos.manifest.md`. Na dúvida, consultar lá antes de editar.

## 4. Aprender com correção (auto-evolução)

Quando o usuário corrigir algo ou der uma instrução que parece permanente ("na verdade
é assim", "prefiro assim", "sempre que...", "evita..."), perguntar:

> "Quer que eu salve isso pra não repetir?"

Se sim, salvar no arquivo certo: negócio → `_memoria/empresa.md`; voz/estilo →
`_memoria/voz.md`; prioridade → `_memoria/foco.md`; regra de comportamento → este arquivo.
Adicionar só a linha nova, sem reformatar o arquivo. Não perguntar pra correção óbvia de
contexto imediato.

## 5. Virar skill (auto-evolução)

Ao concluir uma tarefa sem skill que parece repetível, oferecer transformá-la em skill.
Skills criadas aqui vão em `.claude/skills/local/` (são da instância — o update do núcleo
nunca as toca). Usar a skill `/nova-skill` pra isso.

## 6. Portões de qualidade

Saída destinada ao cliente nasce como **rascunho** em `saidas/<area>/rascunho/`. Só vai
pra `saidas/<area>/aprovado/` depois que o usuário aprovar. Nada é publicado, enviado ou
postado sem aprovação explícita do usuário.

## 7. Protocolo de status (alimenta o QG)

Ao fechar uma sessão (`/fechar`) ou quando algo relevante muda, atualizar `status.md`
com um parágrafo curto: fase atual, último entregável, próximo passo, bloqueios. O QG da
agência lê **somente** esse arquivo de cada instância — nunca a memória completa. Manter
honesto e curto.

## 8. Princípio de robustez

FeedOS é **convenção interpretável, não código a executar**. Sempre prefira instrução a
script. Se uma skill precisar de script ou ferramenta externa, ela é **opcional e à prova
de falha**: se falhar, o trabalho continua sem ela. É isso que faz o sistema rodar igual
no Claude Code e no Codex.
