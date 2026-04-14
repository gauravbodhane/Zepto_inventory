drop table if exists zepto;

-- export data 

select * from zepto_v2;

-- Step 2: add skuid in 1st column 

ALTER TABLE zepto_sql_project.zepto_v2 
ADD COLUMN skuid int AUTO_INCREMENT PRIMARY KEY FIRST;

-- sample data 
select * from zepto_sql_project.zepto_v2
limit 10; 

-- count of rows 
select count(*) from zepto_sql_project.zepto_v2 ;

-- null value
-- no null valus found 
select * from zepto_sql_project.zepto_v2
where name is null
or 
name is null
or 
mrp is null
or 
discountPercent is null
or 
discountedSellingPrice is null
or 
availableQuantity is null
or 
weightInGms is null
or 
outOfStock is null
or 
quantity is null;

-- different product categories
select distinct Category
from zepto_sql_project.zepto_v2
order by Category;

-- products in stock vs out of stock
select outOfStock, count(skuid)
from zepto_sql_project.zepto_v2
group by outOfStock;

-- product names present multiple times 
select name, count(skuid) as "Number of Skuid"
from zepto_sql_project.zepto_v2
group by name 
having count(skuid) > 1
order by count(skuid) desc;

-- data cleaning 

-- products with price = 0
select * from  zepto_sql_project.zepto_v2
where mrp  = 0 or discountedSellingPrice = 0;

-- delete this row
SET SQL_SAFE_UPDATES = 0;
DELETE FROM zepto_sql_project.zepto_v2 WHERE mrp = 0;
SET SQL_SAFE_UPDATES = 1;


 -- convert paise to rupees
 SET SQL_SAFE_UPDATES = 0;

UPDATE zepto_sql_project.zepto_v2
SET mrp = mrp / 100.00,
    discountedSellingPrice = discountedSellingPrice / 100.00;

SET SQL_SAFE_UPDATES = 1;

select mrp, discountedSellingPrice from zepto_sql_project.zepto_v2;
 
 -- Q1. Find the top 10 best-value products based on the discount percentage.
 select distinct name ,mrp, discountPercent
 from zepto_sql_project.zepto_v2
 order by discountPercent desc
 limit 10;
 
 
 -- Q2.what are the Product with high MRP  but Out of Stock.
 select distinct name , mrp 
 from zepto_sql_project.zepto_v2
 where outOfStock = true  and mrp > 300
 order by mrp desc;
 
 -- Q3.Calculate Estimated Revenue for each category.
 select Category,
 sum(discountedSellingPrice * availableQuantity) as TotalRevenue
 from zepto_sql_project.zepto_v2
 group by Category
 order by TotalRevenue;
 
 -- Q4.find all product  where MRP is greater than ₹500 and dicount is less than 10%.
 select distinct name,mrp, discountPercent
 from zepto_sql_project.zepto_v2
 where mrp > 500 and discountPercent < 10
 order by mrp desc, discountPercent desc;
 
 -- Q5.Identify the top 5 categories offering the highest average discount percentage.
 select Category,
round( avg(discountPercent),2) as avg_discount
from zepto_sql_project.zepto_v2
group by Category
order by avg_discount desc
limit 5;
 
 -- Q6. find the price per gram for products above 100g and sort by best values.
 select distinct name , weightInGms, discountedSellingPrice,
 round (discountedSellingPrice / weightInGms,2) as price_Per_gram
 from zepto_sql_project.zepto_v2
 where weightInGms >= 100
 order by price_per_gram;
 
 -- Q7. Group the products into categories like Low, medium, Bluk.
 select distinct name, weightInGms,
 case when weightInGms < 1000 then 'Low' 
 when weightInGms < 500 then 'Medium'
 else 'Bluk'
 end as Weight_category
 from zepto_v2;
 
 -- Q8 what is the Total Inventory Weight Per Category
 SELECT Category,
 SUM(weightInGms * availableQuantity) as total_weight
 from zepto_v2
 group by Category
 order by total_weight;
 
 
 
 
 