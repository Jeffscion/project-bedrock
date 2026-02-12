import json
import boto3
import os

def lambda_handler(event, context):
    print("Event received:", json.dumps(event))
    
    for record in event.get("Records", []):
        bucket = record["s3"]["bucket"]["name"]
        key = record["s3"]["object"]["key"]
        print(f"Processing asset: s3://{bucket}/{key}")
    
    return {
        "statusCode": 200,
        "body": json.dumps("Asset processed successfully")
    }
