#!/usr/bin/env bash
# Uso: scripts/update-cv.sh [CV_es.pdf] [CV_en.pdf]
# Sube los CV como assets del release "cv" (sin commits). La página enlaza a
# .../releases/latest/download/CV-es.pdf y CV-en.pdf, que siempre apuntan a la última subida.
set -euo pipefail
REPO="RenatoVA/RenatoVA.github.io"
ES="${1:-}"; EN="${2:-}"
[ -n "$ES$EN" ] || { echo "Pasa al menos un PDF"; exit 1; }
gh release view cv -R "$REPO" >/dev/null 2>&1 || gh release create cv -R "$REPO" --latest -t "CV" -n "CV actualizado"
tmp=$(mktemp -d)
[ -n "$ES" ] && cp "$ES" "$tmp/CV-es.pdf"
[ -n "$EN" ] && cp "$EN" "$tmp/CV-en.pdf"
gh release upload cv "$tmp"/*.pdf -R "$REPO" --clobber
echo "Listo."
