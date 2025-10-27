import sqlite3
import random
import string

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def create_sqlite_table():
    """Create a SQLite database and table"""
    # Create a connection to SQLite database (it will be created if it doesn't exist)
    conn = sqlite3.connect('example.db')
    
    # Create a cursor object
    cursor = conn.cursor()
    
    # Create a sample table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # Commit the changes
    conn.commit()
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 'john@example.com', 30),
        ('Jane Smith', 'jane@example.com', 25),
        ('Bob Johnson', 'bob@example.com', 35)
    ]
    
    cursor.executemany('INSERT OR IGNORE INTO users (name, email, age) VALUES (?, ?, ?)', sample_data)
    
    # Commit the changes
    conn.commit()
    
    # Close the connection
    conn.close()
    
    print("SQLite table 'users' created successfully with sample data!")

if __name__ == "__main__":
    create_sqlite_table()
    
    # Generate random filename and save this script to that file
    import os
    import shutil
    
    random_filename = create_random_filename()
    
    # Copy this script to the random filename
    current_file = __file__
    destination = os.path.join(os.path.dirname(current_file), random_filename)
    
    shutil.copy2(current_file, destination)
    print(f"Script also saved to: {random_filename}")