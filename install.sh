#!/usr/bin/env bash
# Antigravity 全局配置一键同步脚本（macOS / Linux）
# 用法：
#   方式 1（远程一键安装）：curl -fsSL https://raw.githubusercontent.com/moonlight328/antigravity-AGENTS.md/main/install.sh | bash
#   方式 2（克隆后本地安装）：bash ./install.sh

set -euo pipefail

REPO_RAW_BASE="https://raw.githubusercontent.com/moonlight328/antigravity-AGENTS.md/main"
TARGET_DIR="${HOME}/.gemini/config"
FILES=("AGENTS.md" "PERSONA.md")

mkdir -p "${TARGET_DIR}"

SCRIPT_DIR=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

for FILE in "${FILES[@]}"; do
  DEST="${TARGET_DIR}/${FILE}"

  if [ -f "${DEST}" ]; then
    cp "${DEST}" "${DEST}.bak"
    echo "[备份] 已将原有 ${FILE} 备份至 ${DEST}.bak"
  fi

  if [ -n "${SCRIPT_DIR}" ] && [ -f "${SCRIPT_DIR}/${FILE}" ]; then
    cp "${SCRIPT_DIR}/${FILE}" "${DEST}"
    echo "[同步] 本地复制 ${FILE} -> ${DEST}"
  else
    curl -fsSL "${REPO_RAW_BASE}/${FILE}" -o "${DEST}"
    echo "[下载] ${REPO_RAW_BASE}/${FILE} -> ${DEST}"
  fi
done

echo ""
echo "Antigravity 全局配置已同步完成！重启或新建对话即可生效。"
