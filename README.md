# 👨‍💼 Employee Performance Mapping (SQL Project)

**Author:** Prabudh Sharma  
🔗 **GitHub Profile:** https://github.com/sharmaprabudh  
📂 **Project Repository:** EMPLOYEE-PERFORMANCE-MAPPING  
💼 **LinkedIn:** https://www.linkedin.com/in/prabudh-sharma-680235205/

---

## 📌 Project Overview
This project focuses on **SQL-based employee performance mapping and HR analytics** for **ScienceQtech**, a data science startup.

The goal is to support:
- Annual appraisal reporting
- Employee performance mapping
- Salary analysis
- Bonus calculations
- Experience-based ranking
- Job role standard validation
- Reporting hierarchy analysis
- Department performance insights

The project uses **advanced SQL concepts** for workforce analytics and database performance optimization.

---

## 🎯 Objectives
- Analyze employee performance ratings
- Support HR appraisal decisions
- Validate employee roles against standards
- Calculate bonuses and salary insights
- Improve query performance using indexing
- Create reusable SQL objects
- Strengthen schema design with ER diagrams

---

## 🗂️ Dataset Tables

### 👤 emp_record_table
Contains:
- `EMP_ID`
- `FIRST_NAME`
- `LAST_NAME`
- `GENDER`
- `ROLE`
- `DEPT`
- `EXP`
- `COUNTRY`
- `CONTINENT`
- `SALARY`
- `EMP_RATING`
- `MANAGER_ID`
- `PROJ_ID`

### 📁 proj_table
Contains:
- `PROJECT_ID`
- `PROJ_NAME`
- `DOMAIN`
- `START_DATE`
- `CLOSURE_DATE`
- `DEV_QTR`
- `STATUS`

### 🧠 data_science_team
Contains:
- Employee team details
- Experience
- Role
- Department
- Geography

---

## 🏗️ SQL Concepts Implemented

### ✅ Data Import & ER Design
- Created `employee` database
- Imported CSV datasets
- Designed **ER Diagram**
- Established relationships

---

### ✅ Employee Performance Analysis
- Employee rating filters
- Department-wise employee lists
- Max department ratings
- Reporting hierarchy analysis
- Employees with direct reporters

---

### ✅ Salary & Bonus Analytics
- Minimum salary by role
- Maximum salary by role
- Bonus calculation:
```text
5% of Salary × Employee Rating
```
- Average salary by continent and country

---

### ✅ Advanced SQL Features
Implemented:
- `JOIN`
- `UNION`
- `NESTED QUERY`
- `GROUP BY`
- `RANK()`
- `VIEW`
- `STORED PROCEDURE`
- `STORED FUNCTION`
- `INDEX`
- `EXPLAIN PLAN`

---

### ✅ HR Role Standard Validation
Validated job roles using **stored functions** based on experience:

- `<=2` → Junior Data Scientist
- `2–5` → Associate Data Scientist
- `5–10` → Senior Data Scientist
- `10–12` → Lead Data Scientist
- `12–16` → Manager

This ensures role alignment with company standards.

---

## ⚡ Performance Optimization
Improved query speed using:
- Index on `FIRST_NAME`
- Execution plan validation
- Optimized search for employee `Eric`

---

## 🔄 SQL Workflow
```text
Import Employee Data
        ↓
Create ER Diagram
        ↓
Run HR Queries
        ↓
Salary & Bonus Reports
        ↓
Performance Ranking
        ↓
Role Validation
        ↓
Stored Procedures + Views
        ↓
Index Optimization
        ↓
Final HR Reports
```

---

## 📊 Key Business Insights
- High-performing employees identified
- Salary distribution analyzed
- Bonus expense estimated
- Reporting hierarchy visibility
- Department-level performance mapping
- Experience-based promotions support
- Role mismatch detection

---

## 🧰 Tech Stack
- SQL
- MySQL / PostgreSQL
- ER Diagram
- CSV Import
- Stored Procedures
- Stored Functions
- Window Functions
- Indexing
- Query Optimization

---

## 🚀 Business Value
- Better appraisal decisions
- Fair bonus allocation
- Improved workforce planning
- Faster employee search
- HR automation
- Stronger role standardization
- Better salary benchmarking

---

## 📈 Future Enhancements
- HR dashboard in Power BI
- Promotion prediction model
- Attrition analysis
- Skill gap tracking
- Employee KPI dashboard
- Python HR analytics integration

---

## 👨‍💻 Author
**Prabudh Sharma**  
🔗 GitHub: https://github.com/sharmaprabudh  
📂 Repository: EMPLOYEE-PERFORMANCE-MAPPING  
💼 LinkedIn: https://www.linkedin.com/in/prabudh-sharma-680235205/

---

## ⭐ Project Outcome
Successfully built a **production-style SQL HR analytics and employee performance mapping solution** with salary insights, role validation, ranking, bonus calculation, and query optimization.
