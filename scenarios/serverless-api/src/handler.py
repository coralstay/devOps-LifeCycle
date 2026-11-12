# ---
# title: handler
# description: 200과 인사 메시지 JSON을 돌려주는 서버리스 API Lambda 핸들러
# authors: [coralstay]
# license: AGPL-3.0-only
# status: draft
# created_date: '2026-11-06'
# updated_date: '2026-11-06'
# ---
import json


def handler(event, context):
    return {
        "statusCode": 200,
        "body": json.dumps({"message": "hello from aws-launcher serverless-api"}),
    }
