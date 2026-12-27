


import json
from datetime import datetime, timezone


def lambda_handler(event, context):
    """
    Pathnex serverless microservice.
    """

    response = {
        "status": "success",
        "service": "Pathnex Lambda Microservice",
        "message": "Hello from AWS Lambda!",
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "request_id": getattr(context, "aws_request_id", "local-test")
    }

    return {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps(response)
    }
