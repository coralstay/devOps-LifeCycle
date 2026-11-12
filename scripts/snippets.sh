#!/usr/bin/env bash
# ---
# title: snippets
# description: 핵심 코드 스니펫([[snippet]] / @snippet)을 doctree 또는 grep으로 검색·검증·추출하는 도구
# authors: [coralstay]
# license: AGPL-3.0-only
# status: draft
# created_date: '2026-11-06'
# updated_date: '2026-11-06'
# ---
set -euo pipefail
if command -v doctree >/dev/null 2>&1; then
  exec doctree snippet "$@"  # ---- 1
fi
query="${1:-@snippet}"
grep -rn "$query" practice tips 2>/dev/null || true  # ---- 2

# ======== 노트 ========
# 1 doctree가 있으면 위임
#   설명: doctree 명령이 설치돼 있으면 검색·검증·추출을 모두 넘기고 이 스크립트는 exec로 대체된다.
# 2 doctree 없을 때의 대체 경로
#   설명: practice와 tips에서 기본 키워드 @snippet을 grep한다. 매치가 없어도 || true로 오류로 끝나지 않게 한다.
