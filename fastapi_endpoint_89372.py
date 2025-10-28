from fastapi import FastAPI
from pydantic import BaseModel
import uuid

app = FastAPI()

class Item(BaseModel):
    name: str
    description: str = None

@app.post("/items/")
async def create_item(item: Item):
    """
    Accepts a POST request with item data and returns the created item with a random ID
    """
    # Generate a random ID for the item
    item_id = str(uuid.uuid4())
    
    # In a real application, you would save this to a database
    # For this example, we're just returning the item with the generated ID
    return {
        "id": item_id,
        "name": item.name,
        "description": item.description,
        "message": "Item created successfully"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)