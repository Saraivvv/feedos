---
name: fechar
description: >-
  Encerra a sessão e atualiza o status.md — o resumo de um parágrafo que o QG da
  agência lê pra ter o panorama de cada cliente. Use quando o usuário disser
  "fechar", "encerrar", "terminei", "por hoje é isso", "/fechar", ou ao concluir
  um bloco de trabalho relevante mesmo sem ele pedir, pra o status nunca ficar
  desatualizado. É a skill que mantém o QG enxergando a realidade.
---

# /fechar — encerramento + protocolo de status

O `status.md` é o único arquivo que o QG lê de cada instância — ele nunca abre a
memória completa do cliente. Por isso este resumo precisa ser curto, honesto e
atual: é a interface entre a instância isolada e a visão geral da agência.

## Workflow
1. Olhar o que mudou na sessão: entregas novas em `saidas/`, decisões tomadas,
   mudança de foco, qualquer coisa que travou.
2. Reescrever o `status.md` (sobrescrever, não acumular histórico — o QG quer o
   estado atual, não um diário):
   - **Fase** (ex: onboarding / produção / manutenção)
   - **Último entregável**
   - **Próximo passo**
   - **Bloqueios** (ou "nenhum")
   - **Atualizado em** (data de hoje)
3. Manter em um parágrafo enxuto.
4. Oferecer rodar `/salvar` pra subir o trabalho pro GitHub.

## Regras que protegem o sistema
- **Nada de dado sensível do cliente no status.** O QG é cross-cliente; o status só
  carrega estado de trabalho, nunca informação confidencial daquele negócio.
- **Ser fiel.** Se a sessão empacou, o status diz que empacou. Um status otimista e
  falso quebra a confiança do panorama do QG, que é o ponto inteiro dele existir.
