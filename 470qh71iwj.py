def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event data passed to the Lambda function.
        context: The runtime information of the Lambda function.
        
    Returns:
        dict: A dictionary containing the HTTP response.
    """
    return {
        'statusCode': 200,
        'body': {
            'message': 'Success! Lambda function executed successfully.',
            'status': 'OK'
        },
        'headers': {
            'Content-Type': 'application/json'
        }
    }