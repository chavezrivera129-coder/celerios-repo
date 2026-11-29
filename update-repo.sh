#!/usr/bin/env bash
set -e

REPO_NAME="celerios"
ARCH_DIR="x86_64"

echo "🔄 Entrando a $ARCH_DIR..."
cd "$ARCH_DIR"

echo "🧹 Limpiando bases de datos anteriores..."
rm -f "${REPO_NAME}.db"* "${REPO_NAME}.files"*

echo "📦 Generando nueva base de datos con repo-add..."
repo-add "${REPO_NAME}.db.tar.gz" *.pkg.tar.zst

# Reemplazar symlinks por copias reales para compatibilidad total con GitHub Raw
rm -f "${REPO_NAME}.db" "${REPO_NAME}.files"
cp "${REPO_NAME}.db.tar.gz" "${REPO_NAME}.db"
cp "${REPO_NAME}.files.tar.gz" "${REPO_NAME}.files"

cd ..

echo "🚀 Subiendo cambios a GitHub..."
git add .
MSG="${1:-Actualizar repositorio de paquetes CeleriOS}"
git commit -m "$MSG" || echo "ℹ️ No hay cambios nuevos para confirmar."
git push

echo "✅ ¡Repositorio CeleriOS actualizado y publicado!"
