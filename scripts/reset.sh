#!/usr/bin/env bash
# ---
# title: reset
# description: 실습 폴더의 main.*·test.*를 .skeleton/ 초기 상태로 되돌리는 리셋 도구
# authors: [coralstay]
# license: AGPL-3.0-only
# status: draft
# created_date: '2026-11-06'
# updated_date: '2026-11-06'
# ---
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "사용법: $0 <실습_폴더_경로>" >&2
  exit 1
fi

target="$1"
if [ ! -e "$target" ] && [ -e "practice/$target" ]; then  # ---- 1
  target="practice/$target"
fi

if [ ! -d "$target" ]; then
  echo "실습 디렉토리를 찾을 수 없습니다: $target" >&2
  exit 1
fi

reset_kata_dir() {
  local kdir="$1"
  local skel="$kdir/.skeleton"
  [ -d "$skel" ] || return 0
  for src in "$skel"/*; do
    [ -f "$src" ] || continue
    local base
    base="$(basename "$src")"
    cp -f "$src" "$kdir/$base"  # ---- 2
    chmod 644 "$kdir/$base"
  done
  echo "초기화 완료: $kdir"
}

if [ -d "$target/.skeleton" ]; then
  reset_kata_dir "$target"
else
  find "$target" -type d -name ".skeleton" | sort | while read -r sdir; do  # ---- 3
    reset_kata_dir "$(dirname "$sdir")"
  done
fi

# ======== 노트 ========
# 1 practice/ 접두 생략 지원
#   설명: 인자가 그대로 존재하지 않으면 practice/ 아래 경로로 한 번 더 찾는다. run.sh·test.sh와 같은 규칙이다.
#   관련: scripts/run.sh, scripts/test.sh
# 2 학습자 파일을 덮어쓰는 지점
#   설명: .skeleton/의 원본을 -f로 실습 폴더에 덮어쓴다. 학습자가 쓴 main.*이 사라지므로 이 스크립트에서 가장 파괴적인 줄이다.
#   개념: 멱등
# 3 하위 모든 .skeleton 일괄 복원
#   설명: 대상 폴더 자체에 .skeleton이 없으면 하위의 모든 .skeleton 위치를 찾아 각 부모 폴더를 복원한다. 장 단위 리셋이 된다.
