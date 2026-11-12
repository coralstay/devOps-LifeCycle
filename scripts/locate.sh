#!/usr/bin/env bash
# ---
# title: locate
# description: practice와 원문 페이지(content_data/)에서 키워드를 찾거나 트리를 보여 주는 역추적 네비게이터
# authors: [coralstay]
# license: AGPL-3.0-only
# status: draft
# created_date: '2026-11-06'
# updated_date: '2026-11-06'
# ---
set -euo pipefail
query="${1:---tree}"  # ---- 1
if [ "$query" = "--tree" ]; then
  find practice content_data -maxdepth 4 2>/dev/null | sort
else
  grep -rn "$query" practice content_data 2>/dev/null || true  # ---- 2
fi

# ======== 노트 ========
# 1 인자 없으면 트리 모드
#   설명: 첫 인자가 없으면 --tree가 기본값이라 practice와 content_data의 구조를 깊이 4까지 보여 준다.
# 2 매치가 없어도 실패하지 않는다
#   설명: grep이 매치 없음으로 1을 돌려줘도 || true로 흡수한다. set -e 아래에서 검색 결과 없음이 오류로 끝나지 않게 한다.
#   개념: set -e
