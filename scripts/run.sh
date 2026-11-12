#!/usr/bin/env bash
# ---
# title: run
# description: 실습 폴더의 main.py·main.cpp·main.java·main.sql을 찾아 0.1초 안에 실행하는 고속 실행기
# authors: [coralstay]
# license: AGPL-3.0-only
# status: draft
# created_date: '2026-11-06'
# updated_date: '2026-11-06'
# ---
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "사용법: $0 <실습_폴더_또는_파일_경로> [인자...]" >&2
  exit 1
fi

target="$1"
shift
if [ ! -e "$target" ] && [ -e "practice/$target" ]; then  # ---- 1
  target="practice/$target"
fi

if [ -d "$target" ]; then
  if [ -f "$target/main.py" ]; then
    exec python3 "$target/main.py" "$@"  # ---- 2
  elif [ -f "$target/main.cpp" ]; then
    out="$(mktemp -d)/a.out"
    clang++ -std=c++20 -O2 "$target/main.cpp" -o "$out"  # ---- 3
    exec "$out" "$@"
  elif [ -f "$target/main.java" ]; then
    exec java "$target/main.java" "$@"
  elif [ -f "$target/main.sql" ]; then
    cat "$target/main.sql"  # ---- 4
    exit 0
  fi
fi

echo "실행 가능한 main 파일을 찾을 수 없습니다: $target" >&2
exit 1

# ======== 노트 ========
# 1 practice/ 접두 생략 지원
#   설명: 인자가 그대로 존재하지 않으면 practice/ 아래 경로로 한 번 더 찾는다. 짧은 경로로도 실행할 수 있다.
#   관련: scripts/test.sh, scripts/reset.sh
# 2 exec로 프로세스 교체
#   설명: exec로 셸을 대체해 실습 프로그램의 종료 코드가 그대로 이 스크립트의 종료 코드가 된다.
#   개념: exec
# 3 C++는 임시 디렉터리에 빌드
#   설명: mktemp -d 아래 a.out으로 컴파일해 저장소를 더럽히지 않는다. -O2로 빌드해 빠르게 돈다.
# 4 SQL은 실행하지 않고 출력만
#   설명: DB 없이도 동작하도록 main.sql 내용을 그대로 보여 준다.
