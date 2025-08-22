-- DATA CLEANING PROGRAM

SELECT * 
FROM layoffs;

-- 1. REMOVE DUPLICATES
-- 2. STANDARDIZE THE DATA
-- 3. REMOVE EMPTY AND NULL VALUES
-- 4. REMOVE EXTRA COLUMNS IF EXISTS

----------------------------------------------------------------------------- REMOVING DUPLICATES -----------------------------------------------------------------------------

CREATE TABLE cleaning_1 
LIKE layoffs;

INSERT INTO cleaning_1
SELECT * 
FROM layoffs;

SELECT * 
FROM cleaning_1;

SELECT *, 
ROW_NUMBER() 
OVER (PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions)
AS duplicate_rows
FROM cleaning_1;

WITH new_cte AS 
(SELECT *, 
ROW_NUMBER() 
OVER (PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions)
AS duplicate_rows
FROM cleaning_1)
SELECT * 
FROM new_cte 
WHERE duplicate_rows >1;

CREATE TABLE `cleaning_2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `duplicate_rows` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO cleaning_2
SELECT *, 
ROW_NUMBER() 
OVER (PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions)
AS duplicate_rows
FROM cleaning_1;

SELECT * 
FROM cleaning_2;

DELETE FROM cleaning_2
WHERE duplicate_rows >1;

SELECT * 
FROM cleaning_2
WHERE duplicate_rows >1;

------------------------------------------------------------------------ STANDARD THE DATAS -------------------------------------------------------------------------------------

SELECT * 
FROM cleaning_2;

SELECT company 
FROM cleaning_2;

SELECT DISTINCT company 
FROM cleaning_2;

SELECT DISTINCT TRIM(company)
FROM cleaning_2;

SELECT company, TRIM(company)
FROM cleaning_2;

UPDATE cleaning_2
SET company = TRIM(company);

SELECT location 
FROM cleaning_2;

SELECT DISTINCT location
FROM cleaning_2 ORDER BY 1;

SELECT country 
FROM cleaning_2;

SELECT DISTINCT country 
FROM cleaning_2 ORDER BY 1;

SELECT DISTINCT country
FROM cleaning_2
WHERE country LIKE "United States%";

UPDATE cleaning_2
SET country = "United States"
WHERE country LIKE "United States%";

SELECT country, TRIM(country)
FROM cleaning_2;

SELECT industry 
FROM cleaning_2;

SELECT DISTINCT industry 
FROM cleaning_2 ORDER BY 1;

SELECT DISTINCT industry 
FROM cleaning_2 
WHERE industry LIKE "Crypto%";

UPDATE cleaning_2
SET industry = "Crypto"
WHERE industry LIKE "Crypto%";

UPDATE cleaning_2
SET industry = TRIM(industry);

SELECT `date` 
FROM cleaning_2;

 UPDATE cleaning_2
 SET `date` =  STR_TO_DATE(`date`, '%m/%d/%Y');
 
ALTER TABLE cleaning_2 
MODIFY COLUMN `date` DATE;

----------------------------------------------------------------------------- REMOVE EMPTY AND NULL VALUES --------------------------------------------------------------

SELECT total_laid_off 
FROM cleaning_2 ORDER BY 1;

SELECT percentage_laid_off 
FROM cleaning_2 ORDER BY 1;

SELECT * 
FROM cleaning_2 
WHERE total_laid_off IS NULL 
AND percentage_laid_off IS NULL
AND funds_raised_millions IS NULL;

SELECT funds_raised_millions
FROM cleaning_2 ORDER BY 1;

SELECT * 
FROM cleaning_2;

SELECT *
FROM cleaning_2 
WHERE industry IS NULL;

SELECT * 
FROM cleaning_2 
WHERE industry = "";

SELECT * 
FROM cleaning_2
WHERE industry IS NULL 
OR industry = "";

SELECT *
FROM cleaning_2
WHERE company = "Airbnb";

UPDATE cleaning_2
SET industry = NULL 
WHERE industry = "";

SELECT t1.industry, t2.industry
FROM cleaning_2 AS t1
JOIN cleaning_2 AS t2
		ON t1.company = t2.company
WHERE (t1.industry IS NULL OR t1.industry = "")
AND t2.industry IS NOT NULL;

UPDATE cleaning_2 AS t1
JOIN cleaning_2 AS t2
		ON t1.company = t2.company
SET t1.industry =  t2.industry
WHERE t1.industry IS NULL 
AND t2.industry IS NOT NULL;

SELECT *
FROM cleaning_2
WHERE company LIKE "Bally%";

SELECT * 
FROM cleaning_2 
WHERE total_laid_off IS NULL 
AND percentage_laid_off IS NULL;

DELETE FROM cleaning_2 
WHERE total_laid_off IS NULL 
AND percentage_laid_off IS NULL;

ALTER TABLE  cleaning_2
DROP COLUMN duplicate_rows;