use retail_storedb;
/*
1. Sales & Profit Overview:


|What is the total sales and total profit across all orders?*/

SELECT 	
	SUM(Total_Sales) 		
		AS "Total Sales",	
	SUM(Profit) 		
	AS "Total Profit"
FROM 	
	retail_storedb.order_details
;


-- |Which state or city generates the highest revenue?

SELECT
    list_of_order.State,
    SUM(order_details.Total_Sales) AS "Revenue"
from 
    retail_storedb.list_of_order
JOIN
    retail_storedb.order_details ON list_of_order.order_ID = order_details.order_ID
GROUP BY
    list_of_order.State
ORDER BY
    "Revenue" DESC
LIMIT 5;


-- |Which state has the lowest profit margins?

SELECT 
    list_of_order.State, 
--    SUM(order_details.Profit) AS "Total Profit",
--    SUM(order_details.Total_Sales) AS "Total Sales",
    (SUM(order_details.Profit) / SUM(order_details.Total_Sales)) * 100 AS "Profit Margin"
FROM 
    retail_storedb.list_of_order
JOIN
    retail_storedb.order_details ON list_of_order.Order_ID = order_details.Order_ID
GROUP BY
    list_of_order.State
ORDER BY
    "Profit Margin" ASC
-- LIMIT 10;


	


/*
2. Customer Insights:


 	|Who are our top 10 customers by total spending? */

SELECT 
    list_of_order.Customer_Name,
    SUM(order_details.Total_Sales) AS "Total Spending",
    SUM(order_details.Profit) AS "Total Profit"
FROM 
    retail_storedb.order_details
JOIN 
    retail_storedb.list_of_order
 ON order_details.Order_ID = list_of_order.Order_ID
GROUP BY  
    list_of_order.Customer_Name
ORDER BY 
    "Total Spending" DESC
LIMIT 20;

--	|How many unique customers do we have in total?

SELECT
    COUNT(*) AS "Total Unique Customers"
FROM
    (SELECT DISTINCT
        Customer_Name,
        City,
        State
    FROM
        retail_storedb.list_of_order) AS UniqueCustomers;

-- |Which customers are giving us losses (negative profit)?

SELECT
    list_of_order.Customer_Name,
    list_of_order.City,
    list_of_order.State,
    SUM(order_details.Profit) AS TotalProfit
FROM
    retail_storedb.list_of_order
JOIN
    retail_storedb.order_details ON list_of_order.Order_ID = order_details.Order_ID
GROUP BY
    list_of_order.Customer_Name,
    list_of_order.City,
    list_of_order.State
HAVING
    SUM(order_details.Profit) < 0
ORDER BY
    TotalProfit ASC;


/*
3. Product Analysis

	|Which product category contributes the most to sales?*/

SELECT 
	Category AS "Product Category",
	SUM(Total_sales) as Total_sales
FROM 
	retail_storedb.order_details
group by 
	Category
ORDER BY Total_sales DESC
LIMIT 10;

--	|Within each category, what are the top 3 sub-categories by revenue?

SELECT Category, Sub_Category, Revenue
FROM (
    SELECT 
        Category, 
        Sub_Category,
        SUM(Total_Sales) AS Revenue,
        RANK() OVER (PARTITION BY Category ORDER BY SUM(Total_Sales) DESC) AS rank_in_category
    FROM retail_storedb.order_details
    GROUP BY Category, Sub_Category
) ranked
WHERE rank_in_category <= 3;


--	|Which sub-category has the lowest profit margin?
			
-- profit/sales * 100

SELECT 
	Sub_Category,
--	SUM(Profit) AS "Total Profit",
--	SUM(Total_Sales) AS "Revenue",
	(SUM(Profit)/SUM(Total_Sales)) * 100
	AS "Profit Margin"
FROM 
	retail_storedb.order_details od 
GROUP BY
	Sub_Category 
ORDER BY `Profit Margin` ASC;


/*
4. Order Trends


	|How are sales performing month by month? */

SELECT
	MONTH(list_of_order.Order_Date) 
		AS "Month Number",
	DATE_FORMAT(list_of_order.Order_Date,'%M') 
		AS "Sales Month",
	SUM(order_details.Total_Sales) 
		AS "Total Sales"
FROM
	retail_storedb.list_of_order
JOIN
	retail_storedb.order_details 
		ON list_of_order.Order_ID = order_details.Order_ID
GROUP BY 
	`Month Number`,
 	`Sales Month`
ORDER BY
	`Month Number`;


--	|Is there any seasonality (months with consistently higher sales)?

SELECT 
	MONTH(list_of_order.Order_Date) 
		AS "Month Number",
	DATE_FORMAT(list_of_order.Order_Date,'%M') 	
		AS "Sales Month",
	AVG(order_details.Total_Sales) 
		AS "Monthly Sales"
FROM 
	retail_storedb.list_of_order
JOIN
	retail_storedb.order_details 
		ON list_of_order.Order_ID = order_details.Order_ID 
GROUP BY
	DATE_FORMAT(list_of_order.Order_Date,'%M'),
	MONTH(list_of_order.Order_Date) 
ORDER BY
	"Monthly Sales";



--	|Which month had the highest sales vs. profit?

SELECT 
	MONTH(list_of_order.Order_Date) 
		AS "Month Number",
	DATE_FORMAT(list_of_order.Order_Date,'%M') 	
		AS "Sales Month",
	SUM(Total_Sales)
		AS "Total Sales",
	SUM(Profit)
		AS "Total Profit"
FROM 
	retail_storedb.list_of_order
JOIN
	retail_storedb.order_details
		on list_of_order.Order_ID = order_details.Order_ID 
GROUP BY
	`Month Number`,
	`Sales Month` 
ORDER BY
	`Total Sales` desc
LIMIT 1;


 /*
5. Operational Efficiency

	|What’s the average order value (AOV)? */

SELECT 
	SUM(DISTINCT order_details.Total_Sales) / COUNT(DISTINCT order_details.Order_ID) 
		AS "Average Order Value"
FROM 
 	retail_storedb.order_details;

	
-- 	|What’s the average profit per order?

SELECT 
	SUM(DISTINCT order_details.Profit) / COUNT(DISTINCT order_details.Order_ID) 
		AS "Average Profit Per Order"
FROM 
 	retail_storedb.order_details;


--	|Which orders had quantity above X but negative profit (overselling but losing money)?

SELECT
    list_of_order.Order_ID,
    list_of_order.Customer_Name,
    order_details.Quantity,
    order_details.Profit
FROM
    retail_storedb.list_of_order
JOIN
    retail_storedb.order_details ON list_of_order.Order_ID = order_details.Order_ID
WHERE
    order_details.Quantity > 10 AND order_details.Profit < 0
ORDER BY
    order_details.Quantity DESC;
