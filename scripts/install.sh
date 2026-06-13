#!/usr/bin/env bash
set -euo pipefail
# Uso: bash install.sh [core|qg] [pasta-destino]
# Instala o conteúdo do template NA RAIZ do destino (sem aninhar).
TEMPLATE="${1:-core}"
DEST="${2:-.}"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$HERE/$TEMPLATE"
[ -d "$SRC" ] || { echo "Template '$TEMPLATE' não existe em $SRC"; exit 1; }

if [ -f "$DEST/CLAUDE.md" ]; then
  echo "AVISO: já existe um CLAUDE.md na raiz de '$DEST'."
  echo "Instalação é pra projeto novo. Pra atualizar uma instância existente use /atualizar-sistema."
  read -p "Continuar mesmo assim? (s/N) " ok; [ "$ok" = "s" ] || exit 1
fi

echo "Instalando FeedOS ($TEMPLATE) na raiz de: $DEST"
mkdir -p "$DEST/.claude/skills"
cp -R "$SRC/.claude/skills/." "$DEST/.claude/skills/"   # mescla skills, mantém as que já existem
( cd "$SRC" && for f in *; do
    [ "$f" = ".claude" ] && continue        # já tratado
    cp -R "$f" "$DEST/"
  done )
echo "Pronto. Abra esta pasta no Claude Code/Codex e rode /instalar."
