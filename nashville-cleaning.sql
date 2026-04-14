-- ============================================
-- Project: Nashville Housing Data Cleaning
-- Author: Princess Lerato Kgoedi
-- Tools: SQL Server
-- Description:
-- This script cleans and transforms housing data
-- ============================================

-----------------------------------------------------
-- 1. CREATE CLEAN TABLE
-----------------------------------------------------

SELECT *
INTO NashvilleHousing_Cleaned
FROM PortfolioProject.dbo.NashvilleHousing;

-----------------------------------------------------
-- 2. STANDARDIZE DATE FORMAT
-----------------------------------------------------

ALTER TABLE NashvilleHousing_Cleaned
ADD SaleDateConverted DATE;

UPDATE NashvilleHousing_Cleaned
SET SaleDateConverted = CONVERT(DATE, SaleDate);

-----------------------------------------------------
-- 3. FILL MISSING PROPERTY ADDRESS
-----------------------------------------------------

UPDATE a
SET PropertyAddress = ISNULL(a.PropertyAddress, b.PropertyAddress)
FROM NashvilleHousing_Cleaned a
JOIN NashvilleHousing_Cleaned b
    ON a.ParcelID = b.ParcelID
    AND a.[UniqueID ] <> b.[UniqueID]
WHERE a.PropertyAddress IS NULL;

-----------------------------------------------------
-- 4. SPLIT PROPERTY ADDRESS
-----------------------------------------------------

ALTER TABLE NashvilleHousing_Cleaned
ADD PropertySplitAddress NVARCHAR(255),
    PropertySplitCity NVARCHAR(255);

UPDATE NashvilleHousing_Cleaned
SET PropertySplitAddress = SUBSTRING(PropertyAddress, 1, CHARINDEX(',', PropertyAddress) - 1),
    PropertySplitCity = SUBSTRING(PropertyAddress, CHARINDEX(',', PropertyAddress) + 1, LEN(PropertyAddress));

-----------------------------------------------------
-- 5. SPLIT OWNER ADDRESS
-----------------------------------------------------

ALTER TABLE NashvilleHousing_Cleaned
ADD OwnerSplitAddress NVARCHAR(255),
    OwnerSplitCity NVARCHAR(255),
    OwnerSplitState NVARCHAR(255);

UPDATE NashvilleHousing_Cleaned
SET OwnerSplitAddress = PARSENAME(REPLACE(OwnerAddress, ',', '.'), 3),
    OwnerSplitCity = PARSENAME(REPLACE(OwnerAddress, ',', '.'), 2),
    OwnerSplitState = PARSENAME(REPLACE(OwnerAddress, ',', '.'), 1);

-----------------------------------------------------
-- 6. STANDARDIZE SOLDASVACANT
-----------------------------------------------------

UPDATE NashvilleHousing_Cleaned
SET SoldAsVacant =
    CASE
        WHEN SoldAsVacant = 'Y' THEN 'YES'
        WHEN SoldAsVacant = 'N' THEN 'NO'
        ELSE SoldAsVacant
    END;

-----------------------------------------------------
-- 7. IDENTIFY DUPLICATES
-----------------------------------------------------

WITH RowNumCTE AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY ParcelID, PropertyAddress, SaleDate, SalePrice, LegalReference
            ORDER BY UniqueID
        ) AS row_num
    FROM NashvilleHousing_Cleaned
)
SELECT *
FROM RowNumCTE
WHERE row_num > 1;

-----------------------------------------------------
-- 8. FINAL DATASET
-----------------------------------------------------

SELECT
    ParcelID,
    SalePrice,
    SaleDateConverted,
    PropertySplitAddress,
    PropertySplitCity,
    OwnerSplitState,
    SoldAsVacant
INTO NashvilleHousing_Final
FROM NashvilleHousing_Cleaned;

-----------------------------------------------------
-- NOTE:
-- Raw data preserved, cleaned dataset created.
