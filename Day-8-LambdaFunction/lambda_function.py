import json

def lambda_handler(event_context):
     #TODO implement
     return{
          'statusCode': 200,
          'body':json.dumps('Hello Ninza, good evening')
     }