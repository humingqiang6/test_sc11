from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uuid

app = FastAPI()

# Define a request model
class Item(BaseModel):
    name: str
    description: Optional[str] = None
    value: Optional[float] = None

# Define a response model
class ItemResponse(BaseModel):
    id: str
    name: str
    description: Optional[str] = None
    value: Optional[float] = None

@app.post("/items/", response_model=ItemResponse)
async def create_item(item: Item):
    """
    Accepts a POST request with item data and returns the created item with an ID.
    """
    # Generate a random ID for the item
    item_id = str(uuid.uuid4())
    
    # Create the response object
    response_item = ItemResponse(
        id=item_id,
        name=item.name,
        description=item.description,
        value=item.value
    )
    
    # Here you could save the item to a database
    print(f"Created item: {response_item}")
    
    return response_item

# Health check endpoint
@app.get("/health")
async def health_check():
    return {"status": "healthy"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)