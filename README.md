Nashville Housing Data Cleaning (SQL Server)

Project Overview
This project focuses on cleaning and transforming raw Nashville housing data using SQL Server. The goal is to prepare the dataset for analysis by improving data quality, structure, and consistency.

The dataset contains property sales information including addresses, sale dates, prices, and ownership details.

---

Objectives
- Clean and standardize raw housing data
- Handle missing values
- Split combined address fields into structured columns
- Standardize categorical variables
- Identify and remove duplicate records
- Create a final analysis-ready dataset

---

Data Cleaning Steps

1. Created Clean Working Table
A new table was created to preserve the original raw dataset.

2. Standardized Date Format
Converted `SaleDate` into a proper DATE format for analysis.

3. Handled Missing Values
Populated missing property addresses using related ParcelID records.

4. Split Address Fields
- Split PropertyAddress into:
  - Street Address  
  - City  
- Split OwnerAddress into:
  - Address  
  - City  
  - State  

5. Standardized Categorical Values
Converted `SoldAsVacant` values:
- Y → YES  
- N → NO  

6. Identified Duplicates
Used ROW_NUMBER() window function to detect duplicate records based on key fields.

7. Created Final Dataset
Built a cleaned dataset (`NashvilleHousing_Final`) for analysis purposes.

---

SQL Techniques Used
- SELECT INTO (table creation)
- ALTER TABLE
- UPDATE statements
- CASE statements
- STRING functions (SUBSTRING, CHARINDEX, PARSENAME)
- JOIN operations
- CTE (Common Table Expression)
- Window functions (ROW_NUMBER)

---

Key Outcomes
- Raw data successfully cleaned and structured
- Missing values handled using logical imputation
- Address fields separated for better analysis
- Duplicate records identified for data integrity checks
- Final dataset prepared for BI tools or reporting

---

Tools Used
- SQL Server

---

Author
Princess Lerato Kgoedi
Aspiring Data Analyst | SQL | Data Cleaning | Data Insights

---

Purpose
This project demonstrates practical SQL data cleaning skills used in real-world analytics workflows, focusing on data preparation for reporting and visualization.
