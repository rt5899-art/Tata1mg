# LAST MONTH AT A GLANCE

Use `tata1mg_db`; 
select * from tata1mg_db;
# Tot orders, delivered orders, revenue, aov of oct 2026
SELECT COUNT(order_id) AS Total_orders FROM orders
WHERE YEAR(order_datetime) = 2026 AND MONTH(order_datetime) = 10; 

SELECT COUNT(*) AS Delivered_orders FROM orders
WHERE order_status = 'Delivered'  AND YEAR(order_datetime) = 2026 AND MONTH(order_datetime) = 10;

SELECT SUM(order_value) AS Revenue FROM orders
WHERE order_status = 'Delivered' AND YEAR(order_datetime) = 2026 AND MONTH(order_datetime) = 10;

SELECT ROUND(SUM(order_value) / COUNT(order_id), 2) as avg_order_value FROM orders
WHERE order_status = 'Delivered' AND YEAR(order_datetime) = 2026 AND MONTH(order_datetime) = 10;

SELECT COUNT(*) as Total_orders,
SUM( order_status = "Delivered") AS Delivered_orders,
SUM(CASE WHEN order_status = "Delivered" THEN order_value END) AS Revenue,
ROUND(AVG(CASE WHEN order_status = "Delivered" THEN order_value END),2) AS AOV
FROM orders
WHERE order_datetime >= '2026-10-01' AND order_datetime < '2026-11-01';

# Q2. TOP 10 CITIES BY TOTAL ORDERS & % OF SHARES THESE CITIES SHARE TO TOTAL ORDERS?

SELECT c.city_name, COUNT(o.order_id) AS Total_orders, CONCAT(ROUND((COUNT(o.order_id)/(SELECT COUNT(order_id) FROM orders))*100,2), '%')AS Percent_Of_Total
From cities c
JOIN customers cust  ON cust.city_id = c.city_id
JOIN orders o ON cust.customer_id = o.customer_id
GROUP BY city_name
ORDER BY Total_orders DESC
LIMIT 10;

#Q3. FOR EACH EXPRESS CITIES FIND THE % OF EXPRESS ORDER DELIVERED AFFTER 60 MIN?

WITH express AS (SELECT cities.city_name, timestampdiff(minute, orders.order_datetime, orders.delivered_datetime) min FROM cities
JOIN customers USING(city_id)
JOIN orders USING(customer_id)
WHERE orders.delivery_type = 'Express' AND orders.delivered_datetime IS NOT NULL)

SELECT city_name, COUNT(*) AS Express_orders, ROUND((SUM(min > 60)/COUNT(min)) * 100,2) as Percent_Express_Late_Delivery
FROM express
GROUP BY city_name
ORDER BY Percent_Express_Late_Delivery DESC;  
# MAXIMUM DELAY IN DELIVERY(TIME TAKEN BEYOND 60 MIN TO DELIVERY) ARE MAINLY OCCURING IN PUNE. ITS A PUNE PROBLEM NOT A NATIONWIDE PROBLEM
  
 #Q4. FOR EACH EXPRESS CITIES FIND THE % OF EXPRESS ORDER DELIVERED AFFTER 60 MIN  ?
with express as(select cities.city_name, timestampdiff(minute, orders.order_datetime, orders.delivered_datetime) min_taken
from cities join customers using(city_id)
join orders using(customer_id)
where  orders.delivery_type = 'Express')

select city_name, round(sum(min_taken >60)/count(min_taken)*100,2)  min from express
group by city_name
order by min desc;

# Q5. Compare Fever and Cold Sales in Sept-Oct 2026 With Sept-Oct 2025 By Region, With YoY Growth% ?
with sales as (select cities.region, products.category, (order_items.quantity* order_items.unit_price) as sales, orders.order_datetime period
from cities 
join customers using(city_id)
join orders using(customer_id)
join order_items using(order_id)
join products using(product_id)
where products.category = 'Fever & Cold' and order_items.item_status= 'Fulfilled' and orders.order_status = 'Delivered'),
sales_25 as(select region, sum(sales) as sales25
from sales
where period >= '2025-09-01' and period <= '2025-10-31'
group by region),
sales_26 as(select region, sum(sales) as sales26
from sales
where period >= '2026-09-01' and period <= '2026-10-31'
group by region)
select sales_25.region, sales_25.sales25, sales_26.sales26, round(((sales_26.sales26- sales_25.sales25)/sales_25.sales25)*100,2) as percent_growth_yoy
from sales_25
join sales_26 using(region)
order by percent_growth_yoy desc ;

# Q6. Pune express problem : which hour of the day has the highest average delivery time?

select cities.city_name as city, 
hour(orders.order_datetime)AS order_hour, 
round(avg(timestampdiff(minute, orders.order_datetime,  orders.delivered_datetime)),2) AS avg_delivery_time,
count(*) as total_order
 from cities
join customers using(city_id)
join orders using(customer_id)
where orders.delivery_type = 'Express' and cities.city_name = 'Pune'
group by city, order_hour
order by avg_delivery_time desc;
# The highest average delivery time is 60. which means order placed at 1 am (midnight) getting late because not enough delivery man were available

# Q7. Which acquisition channel brings customers with the highesst average order value?

select customers.acquisition_channel, round(avg(orders.order_value),2) as avg_order_value from customers
join orders using(customer_id)
group by customers.acquisition_channel
order by avg_order_value desc;

# Corporate(acquisition channel) brings customers with the highesst average order value

# Q8. Which Lab Tests have te highest share of Missed or Rescheduled collections?

select lab_tests.test_name, 
count(lab_bookings.booking_id) as total_booking,
sum(case
when lab_bookings.collection_status in ('Missed', 'Rescheduled') then  1 else 0
end) as missed_reshedule_count,
round(sum(case
when lab_bookings.collection_status in ('Missed', 'Rescheduled') then  1 else 0
end)/ count(lab_bookings.booking_id)*100,2) as missed_reshedule_prcnt
from lab_tests 
join lab_bookings using(test_id)
group by lab_tests.test_name
order by missed_reshedule_prcnt desc;

# Malaria Antigen have the highest share of Missed or Rescheduled collections 16.27%

-- Q9  Which customer bought Diabetes medicine 3+ times but ordered nothing in october 2026

select customers.customer_id, customers.customer_name, count(distinct orders.order_id) as purchase_count
from customers 
join orders using(customer_id)
join order_items using(order_id)
join products using(product_id)
where products.category = 'Diabetes' and
orders.order_status != 'Cancelled' and 
customers.customer_id not in
(select distinct customer_id from orders
where order_datetime >= '2026-10-01' and order_datetime < '2026-11-01' and order_status != 'Cancelled')
group by customers.customer_name,customers.customer_id
having purchase_count >= 3;
select * from orders;

-- Q10 Are COD orders cancelled more than UPI or Card or UPI

SELECT  payment_mode, COUNT(order_id) as cancelled_orders FROM orders 
WHERE  order_status = 'Cancelled' AND payment_mode  IN ('COD', 'UPI' , 'Card')
GROUP BY payment_mode;

-- For COD , cancelled orders =277
-- For UPI or Card , cancelled orders =947. No, for COD order cancelled were not more than Card or UPI




