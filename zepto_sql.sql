create database zepto_data_sql;

use zepto_data_sql;

alter table zepto_v2
add column id int not null auto_increment primary key first;

# select sample data
select * from zepto_v2
limit 10;

# check null values
select * from zepto_v2 where
name is null or
mrp is null or
discountPercent is null or
availableQuantity is null or
discountedSellingPrice is null or
weightInGms is null or
outOfStock is null or
quantity is null;

# viewing the category
select distinct category from zepto_v2 order by category;

# check the stocks
select outOfStock, count(id) as Count from zepto_v2 group by outOfStock;

# product name present multiple times:
select name,count(id) as Count
from zepto_v2 
group by name
having count(id) > 1
order by count(id) desc;

## data cleaning

# remove unwanted rows
select * from zepto_v2 where mrp = 0 or discountedSellingPrice=0;

delete from zepto_v2 where mrp=0;

#convert paise into rupees

update zepto_v2 set mrp=mrp/100.0,discountedSellingPrice=discountedSellingPrice/100.0;

select mrp,discountedSellingPrice from zepto_v2;

select * from zepto_v2;

#Q1.Find the top 10 best-value products based on the discount percentage
select distinct name,mrp,discountPercent from zepto_v2
order by discountPercent desc
limit 10;

#Q2.What are the products with high MRP but out of stock
select distinct name,mrp from zepto_v2
where outOfStock = TRUE and mrp > 300
order by mrp desc;

# Q3.Calculate Estimated revenue for each category
select Category,sum(discountedSellingPrice * availableQuantity) as total_revenue from zepto_v2
group by Category
order by total_revenue desc;

# Q4.Find all products where MRP is greater than 500 and discount is less than 10%
select distinct name,mrp,discountPercent from zepto_v2
where mrp > 500 and discountPercent < 10
order by mrp desc,discountPercent desc;

# Q5.Identify the top 5 categories offering the highest average discount percentage
select Category,round(avg(discountPercent),2) as Average
from zepto_v2
group by Category
order by Average desc
limit 5;

# Q6.Find the price per gram for products above 100g and sort by best values
select distinct name,weightInGms,discountedSellingPrice,round(discountedSellingPrice / weightInGms,2) as per_gram
from zepto_v2 
where  weightInGms >= 100
order by per_gram;

# Q7.Group the products into categories like low,medium,bilk
select distinct name,weightInGms,
case when weightInGms < 1000 then 'Low'
	when weightInGms < 4000 then 'Medium'
    else 'Bulk'
    end as weight_category from zepto_v2;
    
# Q8.What is the total inventory weight per category
select Category,sum(weightInGms*availableQuantity) as total_weight from zepto_v2
group by Category 
order by total_weight;