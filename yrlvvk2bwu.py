from fastapi import FastAPI
import uvicorn
import json

app = FastAPI()

@app.post("/data")
async def handle_post_request(data: dict):
    """
    A POST endpoint that accepts JSON data and returns a confirmation message.
    """
    # Process the received data here
    return {
        "message": "POST request received successfully",
        "received_data": data,
        "status": "success"
    }

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)