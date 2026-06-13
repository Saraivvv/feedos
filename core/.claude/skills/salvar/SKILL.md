---
name: salvar
description: >-
  Salva o trabalho da instância no GitHub (commit e push), servindo de backup,
  histórico e portabilidade. Use quando o usuário disser "salvar", "commit",
  "push", "backup", "sobe isso", "guarda o progresso" ou "/salvar". Vale oferecer
  no fim de qualquer sessão produtiva, porque o git é a camada de persistência do
  FeedOS — sem salvar, o trabalho fica só na máquina.
---

# /salvar — backup no GitHub

O git é o que dá ao FeedOS backup, versionamento e portabilidade de graça. Cada
instância é o próprio repositório, então salvar é simples e isolado por negócio.

## Workflow
1. Checar se já existe repositório git aqui (`git status`).
2. **Primeira vez:** inicializar o repo, confirmar/criar o remoto com o usuário e
   fazer o commit inicial. Se não houver remoto, orientar o usuário a criá-lo (não
   criar conta nem autenticar por ele).
3. **Rotina:** mostrar um `git status` resumido (o que mudou), propor uma mensagem
   de commit clara (ou usar a que o usuário deu), e então `add` + `commit` + `push`.

## Formato da mensagem de commit
Curta e descritiva, no que mudou.
**Exemplo 1:** trabalho feito → criou 3 rascunhos de carrossel pro cliente
**Saída:** `conteudo: 3 rascunhos de carrossel`

## Regras que protegem o sistema
- **Nunca** usar `--force`, `reset --hard`, `clean -fd` ou qualquer comando
  destrutivo sem o usuário pedir explicitamente e entender o efeito. Backup que
  apaga trabalho é o oposto de backup.
- Não tocar em credenciais. Se faltar autenticação, explicar e deixar o usuário resolver.
