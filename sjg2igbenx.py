# Filtered DataFrame saved to this file
import pandas as pd

filtered_data = [{'Name': 'David', 'Age': 28, 'City': 'Tokyo', 'Salary': 55000}, {'Name': 'Henry', 'Age': 27, 'City': 'Rome', 'Salary': 58000}]
df = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df)
