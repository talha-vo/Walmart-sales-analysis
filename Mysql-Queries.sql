
 create database walmart_db;
 use walmart_db;
 
 
 create table walmart(
 id int primary key
 );
 
 SELECT * FROM  walmart limit 10;
 
 SELECT COUNT(*) FROM walmart;
 
 SELECT 
 count(*)
 FROM walmart
 GROUP BY payment_method;
 
 
 select count(distinct Branch)
 Branch
 FROM walmart;
 
 
 -- Business Problems
 -- Q1: Find differnt payment method and number of transcations, number of quantity  sold
 
  SELECT payment_method,
 count(*) as no_payments,
 sum(quantity) as no_qnty_sold
 FROM walmart
 GROUP BY payment_method;
 
 
 -- Q2: Identify the highest rated category in each branch , displaying 
 -- branch , category and avg rating
 

SELECT Branch, category,
       AVG(rating) AS avg_rating,
       RANK() OVER (PARTITION BY Branch ORDER BY AVG(rating) DESC) AS `rank`
FROM walmart
GROUP BY 1, 2;


-- Q3: Identify the busiest day for each branch based on the number of transactions

SELECT Branch,
       DATE_FORMAT(STR_TO_DATE(`date`, '%d/%m/%y'), '%W') AS day_name,
       count(*) as no_of_transcations
FROM walmart
Group by 1, 2;


-- Q4: Calculate the total quantity of items sold per payment method

SELECT payment_method,
 sum(quantity) as no_qnty_sold
 FROM walmart
 GROUP BY payment_method;
 
 
 -- Q5: Determine the average, minimum, and maximum rating of categories for each city
 
 SELECT city, category,
 min(rating) as min_rating,
 max(rating) as max_rating,
 avg(rating) as avg_rating
 from walmart
  group by 1, 2;
  
  
  -- Q6: Calculate the total profit for each category
  
  select category,
  sum(total ) as total_revenue,
  sum(total * profit_margin) as profit
  from walmart
  group by 1;
  
  
  
  -- Q7: Determine the most common payment method for each branch
  
  select Branch, payment_method,
  count(*) as total_tanscation,
  rank() over(partition by branch order by count(*)) as 'rank'
  from walmart group by 1, 2;

-- Q8: Categorize sales into Morning, Afternoon, and Evening shifts
 
 select time,
 cast(time as TIME) as time_only
 from walmart;
 
 
 SELECT
    CASE
        WHEN HOUR(time) < 12 THEN 'Morning'
        WHEN HOUR(time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(*) AS num_invoices
FROM walmart
GROUP BY shift
ORDER BY num_invoices DESC;




-- Q9: Identify the  branches with the highest revenue decrease ratio from last year to current year 

SELECT *,
       STR_TO_DATE(date, '%d/%m/%y') AS parsed_date,
       YEAR(STR_TO_DATE(date, '%d/%m/%y')) AS year,
       DATE_FORMAT(STR_TO_DATE(date, '%d/%m/%y'), '%W') AS day_name
FROM walmart;

select Branch,
sum(total) as revenue
from walmart
where YEAR(STR_TO_DATE(date, '%d/%m/%y')) = 2022
group by 1;

















