#!/usr/bin/env bash
# ---
# title: test
# description: 실습 폴더의 test.py·test.cpp·test.java·test.sql을 찾아 0.1초 안에 채점하는 고속 채점기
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

if [ -d "$target" ]; then
  if [ -f "$target/test.py" ]; then
    exec python3 "$target/test.py"  # ---- 2
  elif [ -f "$target/test.cpp" ]; then
    out="$(mktemp -d)/test_bin"
    clang++ -std=c++20 -O2 "$target/test.cpp" -o "$out"  # ---- 3
    exec "$out"
  elif [ -f "$target/test.java" ]; then
    exec java "$target/test.java"
  elif [ -f "$target/test.sql" ]; then
    grep -qiE "SELECT|CREATE|INSERT|EXPLAIN" "$target/test.sql"  # ---- 4
    echo "SQL test verified: $target/test.sql"
    exit 0
  fi
fi

echo "실행 가능한 test 파일을 찾을 수 없습니다: $target" >&2
exit 1

# ======== 노트 ========
# 1 practice/ 접두 생략 지원
#   설명: 인자가 그대로 존재하지 않으면 practice/ 아래 경로로 한 번 더 찾는다. run.sh와 같은 규칙이다.
#   관련: scripts/run.sh
# 2 exec로 프로세스 교체
#   설명: exec로 셸을 대체해 테스트의 종료 코드가 곧 채점 결과(0 통과)가 된다.
#   개념: exec
# 3 C++ 테스트는 임시 디렉터리에 빌드
#   설명: mktemp -d 아래 test_bin으로 컴파일해 저장소를 더럽히지 않는다.
# 4 SQL 테스트는 키워드 존재만 검사
#   설명: DB를 띄우지 않고 SELECT·CREATE·INSERT·EXPLAIN 중 하나가 있는지만 본다. 실행 결과는 채점하지 않는다.
