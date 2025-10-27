import sqlite3
import random
import string

def create_random_table_name():
    """Generate a random table name"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10))

def create_sqlite_table():
    """Create a SQLite database and table"""
    # Generate a random database filename
    db_name = 'database_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.db'
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Generate a random table name
    table_name = create_random_table_name()
    
    # Create a sample table with id, name, and email columns
    create_table_query = f"""
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
    """
    
    cursor.execute(create_table_query)
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 'john@example.com'),
        ('Jane Smith', 'jane@example.com'),
        ('Bob Johnson', 'bob@example.com')
    ]
    
    insert_query = f"INSERT INTO {table_name} (name, email) VALUES (?, ?)"
    cursor.executemany(insert_query, sample_data)
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Database '{db_name}' created successfully!")
    print(f"Table '{table_name}' created with sample data.")
    print(f"Table contains {len(sample_data)} sample records.")

if __name__ == "__main__":
    create_sqlite_table()