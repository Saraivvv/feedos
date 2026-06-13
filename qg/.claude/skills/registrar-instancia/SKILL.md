---
name: registrar-instancia
description: >-
  Registra uma instância (cliente novo, ou a própria Feed) no registry do QG, pra ela
  passar a aparecer no panorama. Use quando o usuário disser "registrar cliente",
  "adicionar instância", "novo cliente no QG", "cadastrar a Feed", "/registrar-instancia".
  É o equivalente do /instalar, mas no nível do orquestrador.
---

# /registrar-instancia — adicionar instância ao portfólio
1. Pedir: nome, caminho local ou URL do repo da instância, e o tipo (`cliente` ou `feed`).
2. Tentar ler o `status.md` dela; se existir, preencher o bloco com os campos atuais.
   Se ainda não tiver status, criar o bloco com a fase "registrada / aguardando status".
3. Acrescentar o bloco em `clientes/registry.md` no formato padrão (igual aos outros).

## Regras
- Lembrar que a **Feed** também entra aqui, como tipo `feed` — ela é uma instância como
  as outras, só que é a sua agência operando o próprio negócio.
- Não duplicar: se já existir bloco com aquele nome/caminho, atualizar em vez de criar outro.
