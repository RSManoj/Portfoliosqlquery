-------------------------------------------------------------------------------- EXPLORATORY INSIDE DATA --------------------------------------------------------------------------
SELECT * 
FROM cleaning_2;

SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM cleaning_2;

SELECT * 
FROM cleaning_2
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC ;

SELECT * 
FROM cleaning_2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;

SELECT company, SUM(total_laid_off)
FROM cleaning_2
GROUP BY company
ORDER BY 2 DESC;

SELECT MIN(`date`), MAX(`date`)
FROM cleaning_2;

SELECT industry, SUM(total_laid_off)
FROM cleaning_2
GROUP BY industry
ORDER BY 2 DESC;

SELECT country, SUM(total_laid_off)
FROM cleaning_2
GROUP BY country
ORDER BY 2 DESC;

SELECT YEAR(`date`), SUM(total_laid_off)
FROM cleaning_2
GROUP BY YEAR(`date`)
ORDER BY 1 DESC;

SELECT MONTH(`date`), SUM(total_laid_off)
FROM cleaning_2
GROUP BY MONTH(`date`)
ORDER BY 1 DESC;

SELECT YEAR(`date`), MONTH(`date`), SUM(total_laid_off)
FROM cleaning_2
WHERE (YEAR(`date`) AND MONTH(`date`)) IS NOT NULL
GROUP BY YEAR(`date`), MONTH(`date`)
ORDER BY YEAR(`date`) ASC, MONTH(`date`) ASC;

SELECT YEAR(`date`), MONTH(`date`), stage, SUM(total_laid_off)
FROM cleaning_2
GROUP BY YEAR(`date`), MONTH(`date`), stage
ORDER BY YEAR(`date`) ASC, MONTH(`date`) ASC, stage;

SELECT YEAR(`date`), MONTH(`date`), country, company, stage, SUM(total_laid_off)
FROM cleaning_2
WHERE (YEAR(`date`) AND MONTH(`date`)) IS NOT NULL
GROUP BY YEAR(`date`), MONTH(`date`), country, company, stage
ORDER BY YEAR(`date`) ASC, MONTH(`date`) ASC, country,company, stage;

SELECT SUBSTRING(`date`, 1, 7) AS `Date`, SUM(total_laid_off) AS roll
FROM cleaning_2
WHERE `date` IS NOT NULL
GROUP BY `date`
ORDER BY 1 ASC;

SELECT company, SUM(total_laid_off)
FROM cleaning_2
GROUP BY company
ORDER BY 2 DESC;

SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM cleaning_2
GROUP BY company, YEAR(`date`)
ORDER BY 3 DESC;

WITH Company_Year_Layoffs AS 
(
SELECT company, YEAR(`date`) AS `year`, SUM(total_laid_off) AS laid_off
FROM cleaning_2
GROUP BY company, YEAR(`date`)
),
 Company_Year_Ranking AS 
(
SELECT *, 
DENSE_RANK () OVER(PARTITION BY `year` ORDER BY laid_off DESC) AS Ranking
FROM Company_Year_Layoffs
WHERE `year` IS NOT NULL 
ORDER BY Ranking
)
SELECT * 
FROM Company_Year_Ranking
WHERE Ranking <= 5;

SELECT * 
FROM cleaning_2;

WITH Company_Year_Layoffs AS 
(
SELECT company, YEAR(`date`) AS `year`, SUM(total_laid_off) AS laid_off
FROM cleaning_2
GROUP BY company, YEAR(`date`)
),
 Company_Year_Ranking AS 
(
SELECT *, 
DENSE_RANK () OVER(PARTITION BY `year` ORDER BY laid_off DESC) AS Ranking
FROM Company_Year_Layoffs
WHERE `year` IS NOT NULL 
ORDER BY Ranking
)
SELECT * 
FROM Company_Year_Ranking
WHERE Ranking <= 5;

SELECT industry,  YEAR (`date`) AS `date`, SUM(total_laid_off) AS laid_off
FROM cleaning_2
WHERE industry IS NOT NULL 
GROUP BY industry, `date`
ORDER BY 3 DESC;


WITH industry_ranking AS 
(
SELECT company, industry,  YEAR (`date`) AS `date`, total_laid_off, SUM(total_laid_off) AS laid_off
FROM cleaning_2
WHERE industry IS NOT NULL 
GROUP BY company, industry, `date`
),
industry_ranking_2 AS 
(
SELECT* , 
DENSE_RANK() OVER(PARTITION BY `date` ORDER BY laid_off DESC) AS rank_no
FROM industry_ranking
WHERE `date` IS NOT NULL
ORDER BY rank_no
)
SELECT * 
FROM industry_ranking_2
WHERE rank_no <=5;

SELECT *
FROM cleaning_2;

SELECT industry, YEAR(`date`) AS `year`, ROUND(AVG(percentage_laid_off), 3) AS `Average`
FROM cleaning_2
WHERE industry IS NOT NULL AND YEAR(`date`) IS NOT NULL
GROUP BY industry, `year` 
ORDER BY 3 DESC;
