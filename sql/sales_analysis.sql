-- Total Sales
select sum(sales) as total_sales
from sales;

-- Total Profit
select sum(profit) as total_profit 
from sales;

-- Sales by Region
select region, sum(sales) as total_sales
from sales
group by region 
order by total_sales desc;

-- Top 10 Products
select product_name, sum(sales) as total_sales
from sales 
group by product_name
order by total_sales desc 
limit 10;

-- Category Performance
select category, sum(sales) as total_sales,
sum(profit) as total_profit 
from sales 
group by category;

-- Monthly Sales Trend
select 
year(order_date) as year,
month(order_date) as month,
round(sum(sales),2) as total_sales
from sales
group by year, month
order by year, month;

-- Sales by Customer Segment
select segment,
round(sum(sales),2) as total_sales,
round(sum(profit),2) as total_profit
from sales
group by segment
order by total_sales desc;

-- Top 10 Cities by Sales
select city,
round(sum(sales),2) as total_sales
from sales
group by city
order by total_sales desc
limit 10;

-- Profitability by Category
select category,
round(sum(sales),2) as total_sales,
round(sum(profit),2) as total_profit
from sales
group by category
order by total_profit desc;

-- Top Products Using Window Function
select product_name,
round(sum(sales),2) as total_sales,
rank() over (order by sum(sales) desc) as sales_rank
from sales
group by product_name
limit 10;



 