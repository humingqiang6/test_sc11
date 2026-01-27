#!/usr/bin/env python3
"""
Script to insert a document into MongoDB using PyMongo
and save the code to a randomly named .py file.
"""

import pymongo
import random
import string

def generate_random_filename(length=10):
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    filename = ''.join(random.choice(letters) for i in range(length))
    return f"{filename}.py"

def insert_document_to_mongodb():
    """Insert a document into MongoDB"""
    try:
        # Connect to MongoDB (default: localhost:27017)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access a database
        db = client["test_database"]
        
        # Create/access a collection
        collection = db["test_collection"]
        
        # Document to insert
        document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York"
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted successfully!")
        print(f"Inserted ID: {result.inserted_id}")
        print(f"Database: test_database")
        print(f"Collection: test_collection")
        
        return True
        
    except pymongo.errors.ConnectionFailure as e:
        print(f"Could not connect to MongoDB: {e}")
        print("Please make sure MongoDB is running on localhost:27017")
        return False
    except Exception as e:
        print(f"An error occurred: {e}")
        return False

if __name__ == "__main__":
    insert_document_to_mongodb()
