create database SQL_Project_P1;
use SQL_Project_P1;

select * from [dbo].[Retail_Sales1];

select count(*) from [dbo].[Retail_Sales1];

-- data cleaning

select * from [dbo].[Retail_Sales1]
where sale_time is null;

select * from [dbo].[Retail_Sales1]
where transactions_id is null or 
sale_time is null or
gender is null or 
category is null or
quantiy is null or 
price_per_unit is null;

delete from Retail_Sales1
where transactions_id is null or 
sale_time is null or
gender is null or 
category is null or
quantiy is null or 
price_per_unit is null;

-- data exploration
-- How many sales we have?

select COUNT(*) Total_sales from Retail_Sales1;

-- How many customers we have?

select COUNT(distinct(customer_id)) Total_customers from Retail_Sales1;

-- How many categories we have?

select COUNT(distinct(category)) Total_categories from Retail_Sales1;
select distinct(category) categories from Retail_Sales1;
-- Data analysis & Business key Problems & answers 

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made 
-- on '2022-11-05'

select * from [dbo].[Retail_Sales1]
where sale_date = '2022-11-05';


-- Q.2 Write a SQL query to retrieve all transactions where the category 
-- is 'Clothing' and the quantity sold is 4 in the month of 
-- Nov-2022

select category, quantiy from [dbo].[Retail_Sales1]
where category = 'Clothing'
and MONTH(sale_Date) = 11
and YEAR(sale_date) = 2022
and quantiy = 4;


-- Q.3 Write a SQL query to calculate the total sales (total_sale) for
-- each category.

select category, sum(Total_Sale) Total_Sales, COUNT(*) Total_orders
from Retail_Sales1
group by category;


-- Q.4 Write a SQL query to find the average age of customers who purchased 
-- items from the 'Beauty' category.

select category, avg(age) Average_age from Retail_Sales1
where category = 'Beauty'
group by category;

-- Q.5 Write a SQL query to find all transactions where the total_sale is 
-- greater than 1000.

select * from Retail_Sales1
where total_sale > 1000;

-- Q.6 Write a SQL query to find the total number of transactions 
-- (transaction_id) made by each gender in each category.

select category, gender, COUNT(transactions_id) Total_Transactions
from Retail_Sales1
group by category, gender;

-- Q.7 Write a SQL query to calculate the average sale for each month. 
-- Find out best selling month in each year

select * from Retail_Sales1;

select year, month, Average_Sale from (
	select YEAR(sale_date) year, MONTH(sale_date) Month,
		AVG(Total_Sale) Average_Sale,
		rank() over (partition by year(Sale_date) order by avg(Total_sale)desc) rank
		from Retail_Sales1
		group by YEAR(sale_date),MONTH(sale_date)) as t1
	where rank = 1;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest 
-- total sales 

select * from Retail_Sales1;

select top 5 customer_id, SUM(Total_sale) Total_Sales
from Retail_Sales1
group by customer_id
order by Total_Sales desc;

-- Q.9 Write a SQL query to find the number of unique customers who 
-- purchased items from each category.

select category, count(distinct(Customer_id)) CustomerCount
from Retail_Sales1
group by category;

-- Q.10 Write a SQL query to create each shift and number of 
-- orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

select * from Retail_Sales1;

with hourly_sales as(
select *, case when datepart(hour, sale_Time) < 12 then 'Morning'
when datepart(hour, sale_Time) between 12 and 17 then 'Afternoon'
else 'Evening'
end as shifts
from Retail_Sales1)
select shifts, count(*) as total_orders from hourly_sales
group by shifts;

-- End of project.



