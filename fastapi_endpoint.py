from fastapi import FastAPI
import random
import string

app = FastAPI()

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.py"

@app.post("/process-data")
async def process_data(data: dict):
    """
    FastAPI endpoint that accepts POST requests with JSON data
    Saves the received data to a randomly named .py file
    """
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the received data to the randomly named file
    with open(random_filename, "w") as f:
        f.write(f"# Data received at POST endpoint\n")
        f.write(f"received_data = {repr(data)}\n")
    
    return {
        "message": "Data saved successfully",
        "filename": random_filename,
        "received_data": data
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)