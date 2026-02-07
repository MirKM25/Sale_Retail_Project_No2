-- CREATE DATABASE about Sale Retail_Sales_Analysis
DROP DATABASE IF EXISTS Retail_Salaes_DB;
CREATE DATABASE IF NOT EXISTS Retail_Sales_DB;
USE Retail_Sales_DB;


DROP TABLE IF EXISTS Sales;
CREATE TABLE Sales(
Transactions_id INT PRIMARY KEY,	
Sale_date DATE,	
Sale_time TIME,	
Customer_id	INT,
Gender	VARCHAR(15),
Age INT,
Category VARCHAR(15),	
Quantiy	INT,
Price_per_unit DECIMAL(10,2),	
Cogs DECIMAL(10,2),	
Total_sale DECIMAL(10,2)
);

SELECT * FROM Sales;

SELECT COUNT(*) FROM Sales;

SELECT * FROM Sales
WHERE Transactions_id IS NULL;

-- Data Exploration
-- How many sales we have?
SELECT COUNT(*) From Sales;

-- How many unique customers we have?
SELECT COUNT(DISTINCT Customer_id) FROM Sales;	

-- How many category we have?
SELECT DISTINCT Category AS Total_Category FROM Sales;

-- Data Analysis & Business key problems & Answers
-- My Analysis & Finding

-- Q.1 Write a SQL Querry to retrives all columns for sales made on '2022-11-05' ?

SELECT * FROM Sales WHERE Sale_date = '2022-11-05';

-- Q.2 Write a SQL Querry to retrives all transctions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov_2022

SELECT *
FROM Sales
WHERE Category = 'Clothing'
AND DATE_FORMAT(Sale_date,'%b_%Y') = 'Nov_2022'
AND Quantiy > 4;
-- Q.3 Write a SQL Querry to calculate the total sales (total_sale) for each category

SELECT Category,
	SUM(Total_sale) AS Net_Sale,
	COUNT(*) AS Total_Orders 
FROM Sales 
GROUP BY Category;

-- Q.4 Write a SQL Querry to find the average age of customers who purchased items from the 'Beauty' Category

SELECT ROUND(AVG(Age),2)
FROM Sales
WHERE Category = 'Beauty';

-- Q.5 Write a SQL Querry to find all transactions where the total_sale is grater than 1000

SELECT * FROM Sales
WHERE Total_sale > 1000;

-- Q.6 Write a SQL Querry to find the total number of transactions made by each gender in each category

SELECT Category,Gender,
	COUNT(*) AS Total_Transactions
FROM Sales
GROUP BY Category,Gender
ORDER BY 1;

-- Q.7 Write a SQL Querry to  calculate the average sale for each month. Find out best selling month in each year

SELECT * FROM
(
SELECT 
	EXTRACT(Year FROM Sale_Date) AS YEAR,
	EXTRACT(Month FROM Sale_Date) AS Month,
    ROUND(AVG(Total_sale),2),
    RANK() OVER(PARTITION BY EXTRACT(Year FROM Sale_Date) ORDER BY AVG(Total_sale) DESC) AS Rank_
FROM Sales
GROUP BY YEAR,Month
ORDER BY 1,3 DESC
) AS t1
WHERE Rank_ = 1;

-- Q.8 Write a SQL Querry to find the top 5 customers based on the highest total_sales


SELECT Customer_id,
	SUM(Total_sale)
FROM Sales
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;

-- Q.9 Write a SQL Querry to find the number of unique customers who purchased items from each category

SELECT 
	Category,
	COUNT(DISTINCT Customer_id) AS Unique_Customers
FROM Sales
GROUP BY Category;

-- Q.10 Write a SQL Querry to create each shift and number of orders (Example Morining <=12, Afternoon between 12 & 17, Evening > 17)

WITH Hourly_sale
AS(
SELECT *,
	CASE
		WHEN EXTRACT(HOUR FROM Sale_time) < 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM Sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
	END AS Shift
FROM Sales
)
SELECT Shift,
	COUNT(*) AS Total_Orders
FROM Hourly_sale
GROUP BY Shift;

-- End of Project.. 