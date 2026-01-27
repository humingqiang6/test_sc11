#!/usr/bin/env python3
"""
Script to insert a document into MongoDB using PyMongo.
"""

from pymongo import MongoClient
import random
import string

def generate_random_name(length=8):
    """Generate a random string for collection/database name."""
    return ''.join(random.choices(string.ascii_lowercase + string.digits, k=length))

def insert_document():
    # Connect to MongoDB (default localhost:27017)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create a database and collection with random names
    db_name = f"test_db_{generate_random_name()}"
    collection_name = f"test_collection_{generate_random_name()}"
    
    db = client[db_name]
    collection = db[collection_name]
    
    # Document to insert
    document = {
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "email": "john.doe@example.com"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted successfully!")
    print(f"Database name: {db_name}")
    print(f"Collection name: {collection_name}")
    print(f"Inserted document ID: {result.inserted_id}")
    print(f"Document content: {document}")
    
    # Close the connection
    client.close()

if __name__ == "__main__":
    insert_document()