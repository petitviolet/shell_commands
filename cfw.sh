#!/usr/bin/env bash
# Cloudflare: キーチェーンのAPIトークンを、このコマンドにだけ渡してwranglerを実行する

if [[ -z "$CLOUDFLARE_ACCOUNT_ID" ]]; then
  echo "cfw: CLOUDFLARE_ACCOUNT_IDが未設定です(.envrcを確認)" >&2
  exit 1
fi
token="$(security find-generic-password -a "$USER" -s "cloudflare-api-token-$CLOUDFLARE_ACCOUNT_ID" -w)" || exit 1
CLOUDFLARE_API_TOKEN="$token" exec npx wrangler "$@"
