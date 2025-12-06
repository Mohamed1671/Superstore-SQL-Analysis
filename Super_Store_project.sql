select *
from [Superstore];

select top 10 * 
from [Superstore];

--show the total num of rows
select count (*)
from [Superstore];


---Checking for Null Values 
select SUM (CASE WHEN (Order_ID) IS NULL THEN 1  ELSE 0 END) AS ORDER_ID_NULL ,
	   SUM(CASE WHEN (Order_Date) IS NULL THEN 1 ELSE 0 END) AS OrderDate_NULL,
	   SUM(CASE WHEN (Sales) IS NULL THEN 1 ELSE 0 END) AS Sales_NULL,
	   SUM(CASE WHEN (Profit) IS NULL THEN 1 ELSE 0 END) AS Profit_NULL

from [Superstore]


--show the row where profit = null 

SELECT *
FROM [Superstore]
WHERE [Profit] IS NULL;

-- declare variable to store avg profit 
DECLARE @avg_profit Float;
select @avg_profit = AVG(Profit)  
from [Superstore]
where Profit is not null;


update [Superstore] set Profit = @avg_profit
where Profit is null ;


/*
select profit 
from [Sample - Superstore]
where profit is null;
*/

---Remove Duplicates

--show duplicate row id 
select Row_ID, count(row_id)
from [Superstore]
group by Row_ID
having count(row_id)>1;


--Make sure that order_date before ship_date 
select *
from [Superstore]
where Order_Date> Ship_Date;

--Searching for outliers 
SELECT 
    MIN(Sales) AS Min_Sales, MAX(Sales) AS Max_Sales,
    MIN(Profit) AS Min_Profit, MAX(Profit) AS Max_Profit,
    MIN(Quantity) AS Min_Quantity, MAX(Quantity) AS Max_Quantity,
    MIN(Discount) AS Min_Discount, MAX(Discount) AS Max_Discount
FROM [Superstore];

-- Check if there is any duplicate

SELECT  [Row_ID], [Order_ID], [Order_Date], [Ship_Date], [Customer_ID], 
    [Customer_Name], [Segment], [Country], [City], [State], [Region], 
    [Product_ID], [Category], [Sub_Category], [Product_Name], 
    [Sales], [Quantity], [Discount], [Profit], COUNT(*) AS count_dup
FROM [Sample - Superstore]
GROUP BY 
    [Row_ID], [Order_ID], [Order_Date], [Ship_Date], [Customer_ID], 
    [Customer_Name], [Segment], [Country], [City], [State], [Region], 
    [Product_ID], [Category], [Sub_Category], [Product_Name], 
    [Sales], [Quantity], [Discount], [Profit]
HAVING COUNT(*) > 1;

--EDA >>>> Exploratory Data Analysis

SELECT 
    AVG(Sales) AS Avg_Sales, MIN(Sales) AS Min_Sales, MAX(Sales) AS Max_Sales,
    AVG(Profit) AS Avg_Profit, MIN(Profit) AS Min_Profit, MAX(Profit) AS Max_Profit,
    AVG(Quantity) AS Avg_Quantity, MIN(Quantity) AS Min_Quantity, MAX(Quantity) AS Max_Quantity,
    AVG(Discount) AS Avg_Discount, MIN(Discount) AS Min_Discount, MAX(Discount) AS Max_Discount
FROM [Superstore];

--1-Total Sales by Category
SELECT Category , ROUND(SUM(SALES), 3) AS TOTAL_SALES
FROM [Superstore]
GROUP BY Category
ORDER BY TOTAL_SALES DESC;


--Total sales for each region
SELECT Region , ROUND(SUM(SALES), 3) AS TOTAL_SALES
FROM [Superstore]
GROUP BY Region
ORDER BY TOTAL_SALES DESC;

--summary of sales, profit, and discount for each segment

SELECT Segment ,ROUND(SUM(PROFIT),3) AS TOTAL_PROOFIT,ROUND(AVG(Discount)*100, 2) AS Avg_Discount_Percentage
, ROUND(SUM(SALES), 3) AS TOTAL_SALES
FROM [Superstore]
GROUP BY Segment
ORDER BY TOTAL_SALES DESC;

--Profit for each sub_category
select  Sub_Category , round(SUM(Profit),2) AS Total_Profit
from [Superstore]
group by Sub_Category
order by Total_Profit DESC;


--Total sales & Profit for each city
SELECT CITY, round(sum(sales),2) AS TOTAL_SALES, round(sum(profit),2) AS TOTAL_PROFIT
FROM [Superstore]
group by CITY
order by sum(sales) DESC;


--THE HIGHEST CITY MAKING PROFIT&SALES
SELECT TOP 1 CITY, round(sum(sales),2) AS TOTAL_SALES, round(sum(profit),2) AS TOTAL_PROFIT
FROM [Superstore]
group by CITY
order by sum(sales) DESC ;


