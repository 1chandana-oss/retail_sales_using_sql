create table retail_sales(
		transcations_id int,
        sale_date date,
        sale_time time,
        customer_id int,
        gender varchar(15),
        age int,
        category varchar(15),
        quantity int,
        price_per_unit float,
        cogs float,
        total_sales float
        );
select * from vendors_schema.retail_sales limit 10;
select count(*) from vendors_schema.retail_sales ;

select * from vendors_schema.retail_sales 
where 
transcations_id is null
or sale_date is null 
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or quantity is null
or price_per_unit is null
or cogs is null
or total_sales is null;

delete from vendors_schema.retail_sales 
where 
transcations_id is null
or sale_date is null 
or sale_time is null
or customer_id is null
or gender is null
or age is null
or category is null
or quantity is null
or price_per_unit is null
or cogs is null
or total_sales is null;

-- data exploration
-- how many sales we have
select count(*) as total_sales from vendors_schema.retail_sales ;

-- how many unique customer they have
select count(distinct customer_id) as total_sales from vendors_schema.retail_sales ;
select distinct category from vendors_schema.retail_sales ;

-- data analysis and business problem and answers
select * from vendors_schema.retail_sales 
where sale_date='2022-10-05';
select category,sum(quantity) 
from vendors_schema.retail_sales
where category='Clothing'
group by 1;

select category,sum(quantity) 
from vendors_schema.retail_sales
group by  category;

select sale_date,total_sales from vendors_schema.retail_sales
where year(sale_date)='2022';

-- calculate total_sales by category
select category,sum(total_sales) as net_sale,
count(*) as total_orders
from vendors_schema.retail_sales
group by 1
order by category;

-- average age of customers who buy from beauty category
select  round(avg(age)) as avg_age
from vendors_schema.retail_sales
where category='beauty';

-- transcations where amount more than 1000
select * from vendors_schema.retail_sales
where total_sales>1000;

-- total transcation by each gender in eact category
select category,gender,count(*) as total_trans
from vendors_schema.retail_sales
group by category,gender order by 1;

-- average sale in each month ,find out best selling month in each year
select 
year(sale_date) as year,
month(sale_date) as month,
round(avg(total_sales),2) as avg_sale
from vendors_schema.retail_sales
group by 1,2
order by 1,3 desc;

-- find out the top five customer with highest total sales
select customer_id,
sum(total_sales) as total_sales
from vendors_schema.retail_sales
group by 1
order by 2 desc
limit 5;

-- find the customers who purchase from each category
select category,count(distinct(customer_id)) as cnt_unique_customer
from vendors_schema.retail_sales
group by category;

-- number of order in each shift
with hourly_sales as (
select *,
case 
when hour(sale_time)<12 then "morning"
when hour(sale_time) between 12 and 17 then "afternoon"
else "evening"
end as shift
from vendors_schema.retail_sales
)
select shift,
count(*) as total_orders 
from hourly_sales 
group by shift;