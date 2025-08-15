#!/usr/bin/env bash
set -euo pipefail

echo "==> Instalando deps do Node (gera package-lock.json)..."
pushd node >/dev/null
npm install >/dev/null 2>&1 || npm install
popd >/dev/null

echo "==> Varredura focada em lockfiles..."
osv-scanner scan -L python/requirements.txt || true
osv-scanner scan -L node/package-lock.json || true

echo
echo "==> Exportando resultados em JSON..."
osv-scanner scan -L python/requirements.txt --format json --output resultado_python.json || true
osv-scanner scan -L node/package-lock.json --format json --output resultado_node.json || true

echo
echo "Pronto! Veja resultado_python.json e resultado_node.json"
