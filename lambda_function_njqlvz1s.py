def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event object passed to the Lambda function.
    context (object): The context object passed to the Lambda function.
    
    Returns:
    dict: A response object containing a success message.
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'body': {
            'message': 'Success! Lambda function executed successfully.',
            'status': 'ok'
        }
    }
    
    return response

# Example usage (this would be triggered by AWS events, not called directly)
if __name__ == "__main__":
    # This is just for local testing
    test_event = {}
    test_context = {}
    result = lambda_handler(test_event, test_context)
    print(result)