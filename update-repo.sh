#!/usr/bin/env bash
set -e
shopt -s nullglob

REPO_NAME="celerios"
ARCH_DIR="x86_64"

echo "🔄 Entrando a $ARCH_DIR..."
cd "$ARCH_DIR"

echo "🧹 Limpiando bases de datos y firmas anteriores..."
rm -f "${REPO_NAME}.db"* "${REPO_NAME}.files"* *.sig

echo "📦 Generando nueva base de datos..."
repo-add "${REPO_NAME}.db.tar.gz" *.pkg.tar.zst

# Reemplazar symlinks por copias reales para GitHub Raw
rm -f "${REPO_NAME}.db" "${REPO_NAME}.files"
cp "${REPO_NAME}.db.tar.gz" "${REPO_NAME}.db"
cp "${REPO_NAME}.files.tar.gz" "${REPO_NAME}.files"

cd ..

echo "⬇ Sincronizando cambios remotos antes de subir..."
git pull --rebase || true

echo "🚀 Subiendo paquetes a GitHub..."
git add .
MSG="${1:-Actualizar repositorio CeleriOS}"
git commit -m "$MSG" || echo "ℹ No hay cambios nuevos para confirmar."
git push

echo "✅ ¡Repositorio CeleriOS publicado con éxito!"
