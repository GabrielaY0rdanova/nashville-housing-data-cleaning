# 📊 Nashville Housing Data Cleaning in SQL

[![SQL](https://img.shields.io/badge/SQL-Server-blue?logo=Microsoft-SQL-Server)](https://www.microsoft.com/en-us/sql-server)

## ✨ One-Line Summary
A guided SQL project to clean and transform Nashville housing sales data into an analysis-ready dataset.

---

## 📝 Project Overview

This project demonstrates **data cleaning and preparation in SQL Server** using the Nashville housing sales dataset.  

This project is based on a **step-by-step SQL tutorial** by [Alex The Analyst](https://www.youtube.com/@AlexTheAnalyst), with the dataset provided in his [tutorial](https://www.youtube.com/watch?v=8rO7ztF4NtU&list=PLUaB-1hjhk8H48Pj32z4GZgGWyylqv85f&index=3). 

**High-level objectives:**  

- 🗓️ Standardize date formats  
- 🛠️ Handle missing values  
- 🏠 Split combined address columns into separate fields  
- 📊 Normalize categorical values  
- ❌ Identify and remove duplicate records  
- 🗑️ Drop redundant columns  

> ⚠ The dataset contains additional columns; all steps and detailed transformations are documented in the SQL script.

---

## 📁 Dataset Description

The dataset contains property and owner information for Nashville housing sales. The columns listed below represent the **primary fields used in this project**:

- 🆔 `ParcelID` – Unique identifier for each property  
- 🏠 `PropertyAddress` – Full property address  
- 👤 `OwnerAddress` – Full owner address  
- 🗓️ `SaleDate` – Date of sale  
- 💰 `SalePrice` – Sale price of the property  
- 📜 `LegalReference` – Legal reference information  
- 🏚️ `SoldAsVacant` – Indicates if the property was sold as vacant (`Y/N`)  
- 🏢 `TaxDistrict` – Tax district of the property  

> The dataset is located in the [`data/`](data) folder:  
> [`data/Nashville Housing Data for Data Cleaning.xlsx`](data/Nashville%20Housing%20Data%20for%20Data%20Cleaning.xlsx)

---

## 🚀 Usage

1. Open the [`NashvilleHousing_Cleaning.sql`](scripts/NashvilleHousing_Cleaning.sql) file in the [`scripts/`](scripts) folder.  
2. Follow the **step-by-step cleaning process** documented with comments.  
3. Run the script in SQL Server to produce a **cleaned and analysis-ready table**.  

---

## 🛠️ Skills Demonstrated

- 🧹 SQL data cleaning and transformation  
- ✂️ String manipulation (`SUBSTRING`, `CHARINDEX`, `PARSENAME`, `LTRIM`, `RTRIM`)  
- 🔀 Conditional logic (`CASE`)  
- 📊 Deduplication with window functions (`ROW_NUMBER`)  
- 🗃️ Safe table modification and column management (`ALTER TABLE`, `DROP COLUMN`)  

---

## 🎓 Credits

- Guided project by [Alex The Analyst](https://www.youtube.com/@AlexTheAnalyst)  
- Dataset sourced from [Alex The Analyst's tutorial](https://www.youtube.com/watch?v=8rO7ztF4NtU&list=PLUaB-1hjhk8H48Pj32z4GZgGWyylqv85f&index=3)

---

*This repository is intended for practice and portfolio purposes only.*