#!/usr/bin/env bash
# 使い方:  ./build.sh 'パスワード'
# → src/index.html を暗号化して docs/index.html に出力する（GitHub Pages が docs/ を配信）
set -euo pipefail
cd "$(dirname "$0")"

PASSWORD="${1:-${STATICRYPT_PASSWORD:-}}"
if [ -z "$PASSWORD" ]; then
  echo "パスワードを渡して: ./build.sh 'パスワード'" >&2
  exit 1
fi

if grep -q 'REPLACE_WITH_VIDEO_ID' src/index.html; then
  echo "⚠️  src/index.html の videoId がまだダミー（REPLACE_WITH_VIDEO_ID）のままだよ" >&2
fi

npx --yes staticrypt src/index.html \
  -d docs \
  -p "$PASSWORD" \
  --remember 30 \
  --short \
  --template-title "paters club RADIO" \
  --template-instructions "会員の皆さまにお知らせしたパスワードを入力してください" \
  --template-placeholder "パスワード" \
  --template-button "再生ページへ" \
  --template-remember "次回から入力を省略する（30日）" \
  --template-error "パスワードが違います" \
  --template-color-primary "#e8c26a" \
  --template-color-secondary "#0f0f12"

echo "✅ 出力: docs/index.html"
