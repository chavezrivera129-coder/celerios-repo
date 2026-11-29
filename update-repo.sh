#!/usr/bin/env bash
set -e

REPO_NAME="celerios"
ARCH_DIR="x86_64"
GPG_KEY="A40AF7BDF474FDEF0A661226CB9DAA82D719CF97"

echo "🔄 Entrando a $ARCH_DIR..."
cd "$ARCH_DIR"

echo "✍️ Firmando paquetes sin firma GPG..."
for pkg in *.pkg.tar.zst; do
    if [ ! -f "${pkg}.sig" ]; then
        echo "   -> Firmando $pkg"
        gpg --default-key "$GPG_KEY" --detach-sign --use-agent "$pkg"
    fi
done

echo "🧹 Limpiando bases de datos anteriores..."
rm -f "${REPO_NAME}.db"* "${REPO_NAME}.files"*

echo "📦 Generando y firmando nueva base de datos..."
repo-add -s -k "$GPG_KEY" "${REPO_NAME}.db.tar.gz" *.pkg.tar.zst

# Reemplazar symlinks por copias reales (datos y firmas) para GitHub Raw
rm -f "${REPO_NAME}.db" "${REPO_NAME}.files" "${REPO_NAME}.db.sig" "${REPO_NAME}.files.sig"
cp "${REPO_NAME}.db.tar.gz" "${REPO_NAME}.db"
cp "${REPO_NAME}.db.tar.gz.sig" "${REPO_NAME}.db.sig"
cp "${REPO_NAME}.files.tar.gz" "${REPO_NAME}.files"
cp "${REPO_NAME}.files.tar.gz.sig" "${REPO_NAME}.files.sig"

cd ..

echo "🚀 Subiendo paquetes firmados a GitHub..."
git add .
MSG="${1:-Firmar paquetes y actualizar repositorio CeleriOS}"
git commit -m "$MSG" || echo "ℹ️ No hay cambios nuevos para confirmar."
git push

echo "✅ ¡Repositorio CeleriOS firmado y publicado con éxito!"
