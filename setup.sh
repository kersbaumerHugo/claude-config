#!/bin/bash
# setup.sh — Reinstancia a configuração do Claude Code num novo ambiente
#
# Uso:
#   cd /caminho/do/projeto
#   bash /caminho/deste/repo/setup.sh
#
# O que faz:
#   1. Instala o pre-commit hook no repositório atual
#   2. Copia as memórias globais para ~/.claude/projects/<projeto>/memory/
#   3. Verifica se o Claude CLI está instalado

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"

echo "======================================"
echo " Claude Code — Setup"
echo "======================================"
echo ""

# 1. Verificar Claude CLI
if ! command -v claude &>/dev/null; then
    echo "❌ Claude CLI não encontrado."
    echo "   Instale em: https://claude.ai/code"
    exit 1
fi
echo "✅ Claude CLI: $(claude --version 2>/dev/null || echo 'instalado')"

# 2. Instalar pre-commit hook
HOOK_TARGET="$PROJECT_ROOT/.git/hooks/pre-commit"
cp "$SCRIPT_DIR/hooks/pre-commit" "$HOOK_TARGET"
chmod +x "$HOOK_TARGET"
echo "✅ Pre-commit hook instalado em: $HOOK_TARGET"

# 3. Instalar memórias globais
# O caminho do Claude para memórias de projeto é derivado do caminho absoluto do projeto
PROJECT_PATH_SLUG=$(echo "$PROJECT_ROOT" | sed 's|/|-|g' | sed 's|^-||')
MEMORY_DIR="$HOME/.claude/projects/$PROJECT_PATH_SLUG/memory"
mkdir -p "$MEMORY_DIR"

# Só copia arquivos de memória genéricos (não project_status — esse fica no repo do projeto)
for f in "$SCRIPT_DIR/memory/"*.md; do
    fname=$(basename "$f")
    if [ "$fname" = "MEMORY.md" ]; then
        # Faz merge: adiciona entradas que ainda não existem
        if [ -f "$MEMORY_DIR/MEMORY.md" ]; then
            while IFS= read -r line; do
                if ! grep -qF "$line" "$MEMORY_DIR/MEMORY.md" 2>/dev/null; then
                    echo "$line" >> "$MEMORY_DIR/MEMORY.md"
                fi
            done < "$f"
            echo "✅ MEMORY.md: entradas mescladas em $MEMORY_DIR/MEMORY.md"
        else
            cp "$f" "$MEMORY_DIR/MEMORY.md"
            echo "✅ MEMORY.md copiado para $MEMORY_DIR/"
        fi
    else
        cp "$f" "$MEMORY_DIR/$fname"
        echo "✅ Memória copiada: $fname"
    fi
done

echo ""
echo "======================================"
echo " Setup concluído!"
echo "======================================"
echo ""
echo "Próximos passos:"
echo "  - Copie o CLAUDE.md do projeto para a raiz do repositório (se ainda não estiver lá)"
echo "  - Execute 'git commit' para testar o hook de code review"
echo ""
