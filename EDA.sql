# Exploratory Data Analysis

SELECT *
from layoffs_staging2;

select MAX(total_laid_off),MAX(percentage_laid_off)
from layoffs_staging2;
select * 
from layoffs_staging2
where percentage_laid_off =1
order by funds_raised_millions desc;

select company,SUM(total_laid_off)
from layoffs_staging2
group by company
order by 2 desc;

select MIN(`date`), max(`date`)
from layoffs_staging2;


select industry,SUM(total_laid_off)
from layoffs_staging2
group by industry
order by 2 desc;

select country,SUM(total_laid_off)
from layoffs_staging2
group by country
order by 2 desc;

select YEAR(`date`),SUM(total_laid_off)
from layoffs_staging2
group by YEAR(`date`)
order by 2 desc;

select stage,SUM(total_laid_off)
from layoffs_staging2
group by stage 
order by 2 desc;

select 	substring(`date`,1,7) as `Month` ,sum(total_laid_off)
from layoffs_staging2
where substring(`date`,1,7) is not null
group by `Month`
order by 1 asc
;


with rolling_total as
(
select 	substring(`date`,1,7) as `Month` ,sum(total_laid_off) as total_off
from layoffs_staging2
where substring(`date`,1,7) is not null
group by `Month`
order by 1 asc
)
select `Month`,total_off,sum(total_off) over (order by `Month`)
from 	rolling_total;

select company,YEAR(`date`),SUM(total_laid_off)
from layoffs_staging2
group by company,YEAR(`date`)
order by 3 desc;

with company_year (company,`year`,total_laid_off)  as
(
select company,YEAR(`date`),sum(total_laid_off)
from layoffs_staging2
group by company,YEAR(`date`)
),company_year_rank as
(select * ,dense_rank() over (partition by `year` order by total_laid_off desc) as ranking
from company_year
where `year` is not null	  
)	
select * 
from company_year_rank
where ranking <=5; 

