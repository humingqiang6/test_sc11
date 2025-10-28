from fastapi import FastAPI

app = FastAPI()

@app.post('/data')
async def handle_post(data: dict):
    return {'message': 'Received data successfully', 'received_data': data}

if __name__ == '__main__':
    import uvicorn
    uvicorn.run(app, host='0.0.0.0', port=8000)
