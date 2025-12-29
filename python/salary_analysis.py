import sqlite3
import pandas as pd

# Connect to SQLite database
conn = sqlite3.connect("../database/employee.db")

# Read employees table
employees = pd.read_sql("SELECT * FROM employees", conn)

print("\n📋 Employee Data")
print(employees)

# Average salary
avg_salary = employees["salary"].mean()
print("\n📊 Average Salary:", avg_salary)

# Highest salary
highest_salary = employees.loc[employees["salary"].idxmax()]
print("\n🏆 Highest Paid Employee")
print(highest_salary)

# Department-wise average salary
dept_salary = employees.groupby("department")["salary"].mean().reset_index()
print("\n📈 Department-wise Average Salary")
print(dept_salary)

# Save result for R visualization
dept_salary.to_csv("../data/department_salary.csv", index=False)

conn.close()
