import psycopg2
from psycopg2 import Error

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to a PostgreSQL database using psycopg2.
    
    Args:
        host: Database host address
        database: Database name
        user: Username for authentication
        password: Password for authentication
        port: Port number (default: 5432)
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        print("Successfully connected to PostgreSQL database")
        return connection
    except Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def main():
    # Example usage - replace with your actual credentials
    connection = connect_to_postgres(
        host="localhost",
        database="your_database",
        user="your_username",
        password="your_password",
        port=5432
    )
    
    if connection:
        try:
            cursor = connection.cursor()
            cursor.execute("SELECT version();")
            db_version = cursor.fetchone()
            print(f"PostgreSQL version: {db_version[0]}")
            cursor.close()
        except Error as e:
            print(f"Error executing query: {e}")
        finally:
            connection.close()
            print("PostgreSQL connection closed")

if __name__ == "__main__":
    main()
