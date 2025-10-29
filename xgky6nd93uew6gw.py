import sqlite3
import random
import string

def create_sample_table():
    """
    Creates a SQLite table in a randomly named database file.
    """
    # Generate a random database name
    db_name = ''.join(random.choices(string.ascii_letters + string.digits, k=12)) + '.db'
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Define a random table name
    table_name = ''.join(random.choices(string.ascii_lowercase, k=8))
    
    # Create a sample table with various data types
    cursor.execute(f'''
        CREATE TABLE IF NOT EXISTS {table_name} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT NOT NULL UNIQUE,
            email TEXT NOT NULL,
            age INTEGER,
            salary REAL,
            is_active BOOLEAN DEFAULT 1,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # Insert some sample data
    sample_data = [
        ('john_doe', 'john@example.com', 30, 50000.0, True),
        ('jane_smith', 'jane@example.com', 25, 60000.0, True),
        ('bob_johnson', 'bob@example.com', 35, 55000.0, False)
    ]
    
    cursor.executemany(f'''
        INSERT INTO {table_name} (username, email, age, salary, is_active)
        VALUES (?, ?, ?, ?, ?)
    ''', sample_data)
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Table '{table_name}' created successfully with sample data in database '{db_name}'")
    print(f"Sample records inserted: {len(sample_data)}")

if __name__ == "__main__":
    create_sample_table()