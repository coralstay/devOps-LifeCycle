# ---
# title: handler
# description: 이벤트 Records의 본문을 출력하고 처리 건수를 돌려주는 Lambda 핸들러
# authors: [coralstay]
# license: AGPL-3.0-only
# status: draft
# created_date: '2026-11-06'
# updated_date: '2026-11-06'
# ---
def handler(event, context):
    for record in event.get("Records", []):
        print(f"processing message: {record.get('body')}")
    return {"processed": len(event.get("Records", []))}
