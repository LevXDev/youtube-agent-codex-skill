#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CODEX_SKILLS="${HOME}/.codex/skills"
CODEX_YOUTUBE="${HOME}/.codex/youtube"

mkdir -p "${CODEX_SKILLS}" "${CODEX_YOUTUBE}"

count=0
for dir in "${REPO_ROOT}"/skills/yt-*; do
  name="$(basename "${dir}")"
  rm -rf "${CODEX_SKILLS}/${name}"
  cp -R "${dir}" "${CODEX_SKILLS}/${name}"
  echo "Installed ${name} -> ${CODEX_SKILLS}/${name}"
  count=$((count + 1))
done

if [ ! -f "${CODEX_YOUTUBE}/voice.md" ]; then
  cp "${REPO_ROOT}/templates/voice.md" "${CODEX_YOUTUBE}/voice.md"
  echo "Created starter voice profile -> ${CODEX_YOUTUBE}/voice.md"
else
  echo "Kept existing voice profile -> ${CODEX_YOUTUBE}/voice.md"
fi

echo ""
echo "Done! All ${count} YouTube skills are ready in OpenAI Codex (\$yt-script, \$yt-package, etc.)."
