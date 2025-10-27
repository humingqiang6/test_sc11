import mysql.connector
import random
import string

def execute_select_query():
    """
    Connects to MySQL database and executes a SELECT query
    """
    try:
        # Database connection parameters - update these with your database details
        connection = mysql.connector.connect(
            host='localhost',  # Change to your MySQL host
            port=3306,         # Change to your MySQL port if different
            database='your_database',  # Change to your database name
            user='your_username',      # Change to your MySQL username
            password='your_password'   # Change to your MySQL password
        )
        
        cursor = connection.cursor()
        
        # Example SELECT query - modify as needed
        select_query = "SELECT * FROM your_table LIMIT 10;"  # Change to your table
        cursor.execute(select_query)
        
        # Fetch all records
        records = cursor.fetchall()
        
        # Print the records
        print(f"Total number of records: {cursor.rowcount}")
        for row in records:
            print(row)
            
    except mysql.connector.Error as error:
        print(f"Error while connecting to MySQL: {error}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Execute the SELECT query
    execute_select_query()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Script saved to: {random_filename}")