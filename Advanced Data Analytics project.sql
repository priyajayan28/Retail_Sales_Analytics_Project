use DatawarehouseAnalytics

--Analyse sales performance over time
select year(order_date) as order_year,month(order_date) as order_month,sum(sales_amount) as Total_sales,
count(distinct customer_key) as Total_customers,sum(quantity) as Total_quantity
from fact_sales
where order_date is not null
group by year(order_date),month(order_date)
order by year(order_date),month(order_date)

--Best performing year
select year(order_date) as order_year,sum(sales_amount) as Total_sales,
count(distinct customer_key) as Total_customers,sum(quantity) as Total_quantity
from fact_sales
where order_date is not null
group by year(order_date)
order by Total_sales desc

--calculate the total sales per month and the running total of sales over time
select order_date,total_sales,sum(total_sales) over (order by order_date) as running_total_sales
from
(
select datetrunc(month,order_date) as order_date,sum(sales_amount) as total_sales
from fact_sales
where order_date is not null
group by datetrunc(month,order_date)
)t

/*Analyse the yearly performance of products by comparing each product's sales 
to both its average sales performance and the previous year's sales*/

with yearly_product_sales as (
select year(s.order_date) as order_year,p.product_name,sum(s.sales_amount) as current_sales
from fact_sales s
left join dim_products p 
on s.product_key=p.product_key
where s.order_date is not null
group by year(s.order_date),p.product_name
)

select order_year,product_name,current_sales,
avg(current_sales) over(partition by product_name) as avg_sales,

current_sales-avg(current_sales) over (partition by product_name) as diff_avg,

case when current_sales-avg(current_sales) over (partition by product_name)>0 then 'Above_avg'
     when current_sales-avg(current_sales) over (partition by product_name)<0 then 'Below_avg'
     else 'Avg'
end avg_change,

lag (current_sales) over (partition by product_name order by order_year) previousyear_sales,
current_sales-lag (current_sales) over (partition by product_name order by order_year) diff_pysales,
case when current_sales-lag (current_sales) over (partition by product_name order by order_year)>0 then 'Increase'
     when current_sales-lag (current_sales) over (partition by product_name order by order_year)<0 then 'Decrease'
     else 'No change'
end py_change

from yearly_product_sales
order by product_name,order_year

--which categories contribute the most to overall sales?
with category_sales as 
(
select p.category,sum(s.sales_amount) as total_sales
from fact_sales s
left join dim_products p
on s.product_key=p.product_key
group by p.category
)

select category,total_sales,
sum(total_sales) over() overall_sales,
concat(round((cast (total_sales as float)/sum(total_sales) over())*100,2),'%') as percentage_of_total
from category_sales
order by total_sales desc

--segment products into cost ranges and count how many products fall into each segment
with product_segments as
(
select product_key,product_name,cost,
case when cost <100 then 'Below 100'
     when cost between 100 and 500 then '100-500'
     when cost between 500 and 1000 then '500-1000'
     else 'above 1000'
end cost_range
from dim_products
)

select cost_range,count(product_key) as total_products
from product_segments
group by cost_range
order by total_products desc

/*group customers into three segments based on their spending behaviour:
 -vip:at least 12 months of history and spending more than 5000
 -regular:at lest 12 months of history but spending 5000 or less
 -new:lifespan less than months
and find total number of customers by each group*/
with customer_spending as
(
select c.customer_key,sum(s.sales_amount) as total_spending,min(order_date) as first_order,max(order_date) as last_order,
datediff(month,min(order_date),max(order_date)) as lifespan
from fact_sales s
left join dim_customers c 
on s.customer_key=c.customer_key
group by c.customer_key
)
 select customer_segment,count(customer_key) as total_customers
 from
 (
 
 select customer_key,
 case when lifespan> 12 and total_spending >5000 then 'VIP'
      when lifespan>=12 and total_spending <=5000 then 'Regular'
      else 'New'
 end customer_segment
 from customer_spending
 )t
 group by customer_segment
 order by total_customers desc

 /* 
 ============================================================================================================================================
 Customer Report
 ============================================================================================================================================
 Purpose: This report consolidates key customer metrics and behaviours

 Highlights:
 1. Gathers essential fields such as names,ages and transaction details.
 2. Segments customers into categories (VIP,Regular,New) and age groups.
 3. Aggregates customer-level metrics:
    -total orders
    -total sales
    -total quantity purchased
    -lifespan
 4. Calculates valuable KPIs:
    -recency (months since last order)
    -average order value
    -average monthly spend
==============================================================================================================================================



  
