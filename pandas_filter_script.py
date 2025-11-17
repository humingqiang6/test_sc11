import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 45, 33, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

# Filter the DataFrame - for example, people with age less than 30
filtered_df = df[df['Age'] < 30]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age < 30):")
print(filtered_df)

# Generate a random filename
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"filtered_data_{random_string}.py"

# Generate random filename
random_filename = generate_random_filename()

# Create the content for the new .py file
file_content = f"""# This file was generated with filtered data
# Filter: Age < 30

import pandas as pd

# Filtered DataFrame
data = {filtered_df.to_dict('records')}

df = pd.DataFrame(data)

print("Filtered DataFrame saved in this file:")
print(df)
"""

# Write the filtered data to the randomly named file
with open(random_filename, 'w') as f:
    f.write(file_content)

print(f"\nFiltered DataFrame has been saved to '{random_filename}'")
print(f"Total records in filtered DataFrame: {len(filtered_df)}")