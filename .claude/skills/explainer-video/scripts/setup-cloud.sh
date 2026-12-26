#!/usr/bin/env bash
# One-time setup per fresh cloud container for the explainer-video skill.
set -euo pipefail
E="$HOME/.cache/doorlessai/explainer-video"
COMMIT=59c67820c7d50dedc981f2fb9fe688d1c129d707
if [ ! -d "$E/.git" ]; then
  git init -q "$E"
  git -C "$E" fetch -q --depth 1 https://github.com/doorlessai/explainer-video.git "$COMMIT"
  git -C "$E" checkout -q FETCH_HEAD
fi
npm --prefix "$E" install --no-audit --no-fund --ignore-scripts
pip install -q edge-tts scipy numpy
# Behind the agent proxy, edge-tts only reads certifi's bundle: add the proxy CA to it.
CA=/root/.ccr/ca-bundle.crt
if [ -f "$CA" ]; then
  B="$(python3 -c 'import certifi; print(certifi.where())')"
  grep -q '# agent-proxy-ca' "$B" || { echo '# agent-proxy-ca'; cat "$CA"; } >> "$B"
fi
echo "Ready. Use: export CHROME_PATH=/opt/pw-browsers/chromium"
