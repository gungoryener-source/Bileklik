#!/usr/bin/env bash
# Test portalı (portal-canli) ve demo (demo-canli) dalına yalnızca yığının
# en üstündeki PR yazar. Yoksa alttaki bir PR'a gelen commit, üstteki
# PR'ların özelliklerini canlıdan siler.
#
# Kural:
# - Elle çalıştırma (workflow_dispatch): her zaman yazar.
# - PR: açık PR'lar arasında üzerine başka PR açılmamış olanlar (yığın
#   uçları) içinde numarası en büyük olansa yazar.
# - main'e push: açık PR yoksa yazar.
#
# Çıktı: GITHUB_OUTPUT'a publish=true|false.
set -euo pipefail

out="${GITHUB_OUTPUT:-/dev/stdout}"
case "${GITHUB_EVENT_NAME:-}" in
  workflow_dispatch)
    echo "Elle çalıştırıldı: yayına alınır."
    echo "publish=true" >>"$out"
    exit 0
    ;;
esac

prs=$(gh api "repos/${GITHUB_REPOSITORY}/pulls?state=open&per_page=100" \
  --jq '[.[] | {n: .number, h: .head.ref, b: .base.ref}]')
top=$(jq -r '. as $all | [ .[] | select(.h as $h | ($all | map(.b) | index($h)) == null) | .n ] | max // empty' <<<"$prs")

if [ "${GITHUB_EVENT_NAME:-}" = "pull_request" ]; then
  if [ "${PR_NUMBER:-}" = "$top" ]; then
    echo "PR #${PR_NUMBER} yığının en üstünde: yayına alınır."
    echo "publish=true" >>"$out"
  else
    echo "PR #${PR_NUMBER} en üstte değil (en üst: #${top:-yok}); canlıya yazılmaz."
    echo "publish=false" >>"$out"
  fi
  exit 0
fi

if [ "$(jq length <<<"$prs")" = "0" ]; then
  echo "Açık PR yok: main yayına alınır."
  echo "publish=true" >>"$out"
else
  echo "Açık PR var (en üst: #${top}); main canlıya yazılmaz."
  echo "publish=false" >>"$out"
fi
