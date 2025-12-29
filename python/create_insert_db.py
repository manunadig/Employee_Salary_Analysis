import sqlite3
import pandas as pd

# Load CSV data
df = pd.read_csv("data/employees.csv")

# Connect to SQLite database
conn = sqlite3.connect("database/employee.db")
cursor = conn.cursor()

# Drop table if already exists (avoids duplicate insertion)
cursor.execute("DROP TABLE IF EXISTS employees")

# Create employees table
cursor.execute("""
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    name TEXT,
    department TEXT,
    designation TEXT,
    salary INTEGER,
    experience INTEGER
)
""")

# Insert CSV data into table
df.to_sql("employees", conn, if_exists="append", index=False)

print("✅ Database created and data inserted successfully.")

conn.commit()
conn.close()
