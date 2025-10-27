from fastapi import FastAPI
import uvicorn
from pydantic import BaseModel
from typing import Optional

app = FastAPI()

class Item(BaseModel):
    name: str
    description: Optional[str] = None
    price: float
    tax: Optional[float] = None

@app.post('/items/')
async def create_item(item: Item):
    return {
        'name': item.name,
        'description': item.description,
        'price': item.price,
        'tax': item.tax
    }

if __name__ == '__main__':
    uvicorn.run(app, host='0.0.0.0', port=8000)
