#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIST_DIR="${ROOT_DIR}/dist"
STAGE_DIR="${DIST_DIR}/_stage"
ZIP_PATH="${DIST_DIR}/tapbelt-plugin.zip"

python3 -c "import json; json.load(open('${ROOT_DIR}/plugin.json')); json.load(open('${ROOT_DIR}/mcp.json'))"

rm -rf "${STAGE_DIR}" "${ZIP_PATH}"
mkdir -p "${STAGE_DIR}/skills/tapbelt" "${STAGE_DIR}/assets"

cp "${ROOT_DIR}/plugin.json" "${STAGE_DIR}/plugin.json"
cp "${ROOT_DIR}/mcp.json" "${STAGE_DIR}/mcp.json"
cp "${ROOT_DIR}/skills/tapbelt/SKILL.md" "${STAGE_DIR}/skills/tapbelt/SKILL.md"
cp "${ROOT_DIR}/assets/icon-light.png" "${STAGE_DIR}/assets/icon-light.png"
cp "${ROOT_DIR}/assets/icon-dark.png" "${STAGE_DIR}/assets/icon-dark.png"
cp "${ROOT_DIR}/assets/icon.svg" "${STAGE_DIR}/assets/icon.svg"

(cd "${STAGE_DIR}" && zip -qr "${ZIP_PATH}" .)
rm -rf "${STAGE_DIR}"

echo "Built: ${ZIP_PATH} ($(wc -c < "${ZIP_PATH}") bytes)"
