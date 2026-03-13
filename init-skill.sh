#!/bin/bash
# init-skill.sh - Copia los archivos del skill de documentación a un proyecto existente

set -e

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-.}"

echo "📄 Inicializando Project Documentation Skill en: $TARGET_DIR"

# Copiar archivos .md y .json, sin sobrescribir si ya existen (para no perder datos)
cp -n "$SOURCE_DIR"/context.md \
      "$SOURCE_DIR"/fix.md \
      "$SOURCE_DIR"/avances.md \
      "$SOURCE_DIR"/.docs-config.json \
      "$TARGET_DIR/" 2>/dev/null || true

echo "✅ Archivos copiados. Existentes no fueron sobrescritos."
echo ""
echo "Archivos en el destino:"
ls -la "$TARGET_DIR"/{context.md,fix.md,avances.md,.docs-config.json} 2>/dev/null || echo "Algunos archivos no se copiaron (puede que ya existieran)."
