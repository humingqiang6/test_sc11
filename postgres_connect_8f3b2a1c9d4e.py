import psycopg2
from psycopg2 import sql
import os
from typing import Optional

def connect_to_postgresql(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "",
    port: str = "5432"
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to a PostgreSQL database using psycopg2.
    
    Args:
        host: Database host address
        database: Name of the database to connect to
        user: Database user name
        password: Password for the database user
        port: Database port number
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Establish the connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def test_connection():
    """Test the PostgreSQL connection with environment variables or defaults."""
    # You can set these as environment variables for security
    db_host = os.getenv('DB_HOST', 'localhost')
    db_name = os.getenv('DB_NAME', 'postgres')
    db_user = os.getenv('DB_USER', 'postgres')
    db_password = os.getenv('DB_PASSWORD', '')  # In production, use secure method to store password
    db_port = os.getenv('DB_PORT', '5432')
    
    connection = connect_to_postgresql(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_password,
        port=db_port
    )
    
    if connection:
        try:
            # Create a cursor to perform database operations
            cursor = connection.cursor()
            
            # Execute a simple query
            cursor.execute('SELECT version();')
            db_version = cursor.fetchone()
            print(f"PostgreSQL database version: {db_version[0]}")
            
            # Close cursor and connection
            cursor.close()
            connection.close()
            print("PostgreSQL connection closed")
            
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            if connection:
                connection.close()

if __name__ == "__main__":
    test_connection()