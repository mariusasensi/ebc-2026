#!/usr/bin/env bash
# Puja la web al NAS com a pàgina «ebc» de Memory Alpha i l'afegeix a la home.
#   bash scripts/deploy-nas.sh
# Cal l'SSH del NAS (la mateixa clau que memory-alpha) i el repo memory-alpha al costat d'aquest.
set -euo pipefail

NAS_HOST="${NAS_HOST:-spock.admin@memory-alpha.local}"
NAS_KEY="${NAS_KEY:-${HOME}/.ssh/mmm_nas}"
APP_DIR="${APP_DIR:-/volume1/docker/page-ebc}"
MA_DIR="${MA_DIR:-$(cd "$(dirname "$0")/../.." && pwd)/memory-alpha}"

cd "$(dirname "$0")/.."

if [ -z "${NAS_SSH_BIN:-}" ] && [ -x /c/Windows/System32/OpenSSH/ssh.exe ]; then
  NAS_SSH_BIN=/c/Windows/System32/OpenSSH/ssh.exe
  command -v cygpath >/dev/null 2>&1 && NAS_KEY="$(cygpath -w "${NAS_KEY}")"
fi
# shellcheck disable=SC2206
SSH=("${NAS_SSH_BIN:-ssh}" -i "${NAS_KEY}" -o IdentitiesOnly=yes -o BatchMode=yes -o ConnectTimeout=10 ${NAS_SSH_OPTS:--4} "${NAS_HOST}")

echo "==> Fitxers"
tar cf - Dockerfile compose.yml nginx.conf index.html manifest.webmanifest sw.js og.jpg ./*.png gpx img pdf vendor \
  | "${SSH[@]}" "mkdir -p '${APP_DIR}' && cd '${APP_DIR}' && rm -rf gpx img pdf vendor && tar xf -"

echo "==> Arrencada"
"${SSH[@]}" "cd '${APP_DIR}' && docker compose up -d --build --remove-orphans && docker compose ps"

echo "==> Home de Memory Alpha"
bash "${MA_DIR}/scripts/deploy.sh" --pages
