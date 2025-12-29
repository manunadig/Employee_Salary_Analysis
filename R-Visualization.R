# Load required library
library(ggplot2)

# -------------------------------
# Load Data
# -------------------------------
employees <- read.csv("C:/Users/LENOVO/Desktop/mtech/Employee_Salary_Analysis/data/employees.csv")
dept_salary <- read.csv("C:/Users/LENOVO/Desktop/mtech/Employee_Salary_Analysis/data/department_salary.csv")

# -------------------------------
# 1️⃣ Bar Chart: Average Salary by Department
# -------------------------------
ggplot(dept_salary, aes(x = department, y = salary, fill = department)) +
  geom_bar(stat = "identity") +
  labs(
    title = "Average Salary by Department",
    x = "Department",
    y = "Average Salary"
  ) +
  theme_minimal()

# -------------------------------
# 2️⃣ Bar Chart: Salary of Each Employee
# -------------------------------
ggplot(employees, aes(x = name, y = salary, fill = department)) +
  geom_bar(stat = "identity") +
  labs(
    title = "Employee-wise Salary Comparison",
    x = "Employee Name",
    y = "Salary"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

# -------------------------------
# 3️⃣ Scatter Plot: Experience vs Salary
# -------------------------------
ggplot(employees, aes(x = experience, y = salary, color = department)) +
  geom_point(size = 3) +
  labs(
    title = "Experience vs Salary",
    x = "Years of Experience",
    y = "Salary"
  ) +
  theme_minimal()

# -------------------------------
# 4️⃣ Histogram: Salary Distribution
# -------------------------------
ggplot(employees, aes(x = salary)) +
  geom_histogram(binwidth = 5000, fill = "steelblue", color = "black") +
  labs(
    title = "Salary Distribution",
    x = "Salary",
    y = "Number of Employees"
  ) +
  theme_minimal()
