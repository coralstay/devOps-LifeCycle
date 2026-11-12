# ---
# title: handler
# description: 예약 실행 시 로그만 남기고 ok를 돌려주는 배치 작업 Lambda 핸들러
# authors: [coralstay]
# license: AGPL-3.0-only
# status: draft
# created_date: '2026-11-06'
# updated_date: '2026-11-06'
# ---
def handler(event, context):
    print("running scheduled batch job")
    return {"status": "ok"}
