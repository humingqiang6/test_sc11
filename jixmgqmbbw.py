import psycopg2
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    Note: You'll need to update the connection parameters with your actual database details
    """
    try:
        # Connection parameters - update these with your actual database details
        connection = psycopg2.connect(
            host="localhost",          # Database host
            database="your_database",  # Database name
            user="your_username",      # Database user
            password="your_password",  # Database password
            port="5432"               # Database port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database. Version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        
        print("PostgreSQL connection is closed.")
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the connection
    success = connect_to_postgres()
    
    # Copy this script to the random filename regardless of connection status
    import shutil
    # This will create a copy of this script with a random name in the current directory
    shutil.copy(__file__, f"/workspace/{random_filename}")
    print(f"This script has been copied to: {random_filename}")
    
    if success:
        print(f"Successfully connected to PostgreSQL!")
    else:
        print("Failed to connect to PostgreSQL.")