/*
====================================================================
Project: Data Cleaning in SQL – Nashville Housing Dataset
Description:
This project focuses on cleaning and preparing housing sales data
using SQL Server. The main tasks include:

• Standardizing date formats
• Handling NULL values
• Splitting address columns into separate fields
• Normalizing categorical values
• Removing duplicate records
• Dropping unused columns

====================================================================
*/


--------------------------------------------------------------------
-- 1. Inspect Raw Data
-- Objective: Explore dataset and understand structure
-- Tools Used: SELECT
--------------------------------------------------------------------

SELECT *
FROM NashvilleHousing;


--------------------------------------------------------------------
-- 2. Standardize Date Format
-- Objective: Convert SaleDate to consistent DATE format
-- Tools Used: ALTER TABLE, UPDATE, CONVERT()
--------------------------------------------------------------------

-- Create a new column for safe conversion
ALTER TABLE NashvilleHousing
ADD SaleDateConverted DATE;

-- Populate SaleDateConverted with cleaned dates
UPDATE NashvilleHousing
SET SaleDateConverted = CONVERT(DATE, SaleDate);


--------------------------------------------------------------------
-- 3. Populate Missing PropertyAddress using ParcelID
-- Objective: Fill NULL PropertyAddress values based on ParcelID
-- Tools Used: UPDATE, JOIN, ISNULL()
--------------------------------------------------------------------

UPDATE a
SET a.PropertyAddress = b.PropertyAddress
FROM NashvilleHousing a
JOIN NashvilleHousing b
    ON a.ParcelID = b.ParcelID
    AND a.[UniqueID ] <> b.[UniqueID ]
WHERE a.PropertyAddress IS NULL
  AND b.PropertyAddress IS NOT NULL;


--------------------------------------------------------------------
-- 4. Split PropertyAddress into Address and City
-- Objective: Separate combined PropertyAddress column
-- Tools Used: ALTER TABLE, SUBSTRING(), CHARINDEX(), LTRIM(), RTRIM()
--------------------------------------------------------------------

ALTER TABLE NashvilleHousing
ADD PropertySplitAddress NVARCHAR(255),
    PropertySplitCity NVARCHAR(255);

UPDATE NashvilleHousing
SET 
    PropertySplitAddress = LTRIM(RTRIM(SUBSTRING(PropertyAddress, 1, CHARINDEX(',', PropertyAddress) - 1))),
    PropertySplitCity = LTRIM(RTRIM(SUBSTRING(PropertyAddress, CHARINDEX(',', PropertyAddress) + 1, LEN(PropertyAddress))));


--------------------------------------------------------------------
-- 5. Split OwnerAddress into Address, City, State
-- Objective: Separate OwnerAddress into structured fields
-- Tools Used: ALTER TABLE, PARSENAME(), REPLACE(), LTRIM(), RTRIM()
--------------------------------------------------------------------

ALTER TABLE NashvilleHousing
ADD OwnerSplitAddress NVARCHAR(255),
    OwnerSplitCity NVARCHAR(255),
    OwnerSplitState NVARCHAR(255);

UPDATE NashvilleHousing
SET 
    OwnerSplitAddress = LTRIM(RTRIM(PARSENAME(REPLACE(OwnerAddress, ',', '.'), 3))),
    OwnerSplitCity = LTRIM(RTRIM(PARSENAME(REPLACE(OwnerAddress, ',', '.'), 2))),
    OwnerSplitState = LTRIM(RTRIM(PARSENAME(REPLACE(OwnerAddress, ',', '.'), 1)));


--------------------------------------------------------------------
-- 6. Standardize SoldAsVacant Values (Y/N → Yes/No)
-- Objective: Normalize categorical values
-- Tools Used: UPDATE, CASE
--------------------------------------------------------------------

UPDATE NashvilleHousing
SET SoldAsVacant = 
    CASE 
        WHEN SoldAsVacant = 'Y' THEN 'Yes'
        WHEN SoldAsVacant = 'N' THEN 'No'
        ELSE SoldAsVacant
    END;


--------------------------------------------------------------------
-- 7. Identify Duplicate Records
-- Objective: Detect duplicates using window function
-- Tools Used: CTE (WITH), ROW_NUMBER(), PARTITION BY, ORDER BY
--------------------------------------------------------------------

WITH RowNumCTE AS (
    SELECT *,
        ROW_NUMBER() OVER(
            PARTITION BY 
                ParcelID, 
                PropertyAddress,
                SalePrice,
                SaleDateConverted,
                LegalReference
            ORDER BY UniqueID
        ) AS row_num
    FROM NashvilleHousing
)

SELECT *
FROM RowNumCTE
WHERE row_num > 1;


--------------------------------------------------------------------
-- 8. Remove Duplicate Records
-- Objective: Keep only the first occurrence of each duplicate group
-- Tools Used: CTE, ROW_NUMBER(), DELETE
--------------------------------------------------------------------

WITH RowNumCTE AS (
    SELECT *,
        ROW_NUMBER() OVER(
            PARTITION BY 
                ParcelID,
                PropertyAddress,
                SalePrice,
                SaleDateConverted,
                LegalReference
            ORDER BY UniqueID
        ) AS row_num
    FROM NashvilleHousing
)

DELETE FROM RowNumCTE
WHERE row_num > 1;


--------------------------------------------------------------------
-- 9. Drop Unused Columns
-- Objective: Remove original and redundant columns after cleaning
-- Tools Used: ALTER TABLE, DROP COLUMN
--------------------------------------------------------------------

ALTER TABLE NashvilleHousing
DROP COLUMN 
    OwnerAddress, 
    TaxDistrict, 
    PropertyAddress, 
    SaleDate;


--------------------------------------------------------------------
-- 10. Final Cleaned Dataset
-- Objective: View the cleaned and transformed table
-- Tools Used: SELECT
--------------------------------------------------------------------

SELECT *
FROM NashvilleHousing;