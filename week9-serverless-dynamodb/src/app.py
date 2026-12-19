import json
import os

import boto3
from boto3.dynamodb.conditions import Key

CODE_VERSION = "v2"
table = boto3.resource("dynamodb").Table(os.environ["TABLE_NAME"])


def reply(status, body):
    return {
        "statusCode": status,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps(body),
    }


def handler(event, context):
    method = event.get("httpMethod")
    print(json.dumps({"codeVersion": CODE_VERSION,
                      "functionVersion": context.function_version,
                      "method": method}))
    if method is None:
        return {"codeVersion": CODE_VERSION,
                "functionVersion": context.function_version}
    if method == "POST":
        note = json.loads(event["body"])
        item = {"userId": note["userId"], "noteId": note["noteId"],
                "text": note["text"]}
        table.put_item(Item=item)
        return reply(201, {"saved": item, "codeVersion": CODE_VERSION})
    user_id = event["pathParameters"]["userId"]
    result = table.query(KeyConditionExpression=Key("userId").eq(user_id))
    return reply(200, {"items": result["Items"], "codeVersion": CODE_VERSION})
