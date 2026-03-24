Sales Analysis : Revenue by regions
-------------------------------------------------------
SELECT r.region_name,
       SUM(o.total_amount) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN regions r ON c.region_id = r.region_id
GROUP BY r.region_name
ORDER BY revenue DESC;
-------------------------------------------------------
Top Products:
-------------------------------------------------------
SELECT p.product_name,
       SUM(o.total_amount) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 10;
-------------------------------------------------------
Monthly Growth:
-------------------------------------------------------
SELECT 
    strftime('%Y-%m', order_date) AS month,
    SUM(total_amount) AS revenue
FROM orders
GROUP BY month
ORDER BY month;
----------------------------------------------------------
==========================================================
----------------------------------------------------------
CUSTOMER ANALYSIS : Repeat Customers:
----------------------------------------------------------
SELECT customer_id,
       COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 1;
----------------------------------------------------------
High Value Customer:
----------------------------------------------------------
select c.customer_id, c.customer_name,
	sum(o.total_amount) as Amount
    from orders o 
    join customers c ON
    c.customer_id = o.customer_id
    GROUP by customer_name 
    order by Amount desc 
    LIMIT 10;
----------------------------------------------------------
Customer Segments : 
----------------------------------------------------------
select customer_id,
	sum(total_amount) as spent,
    CASE
     when sum(total_amount) > 50000 then 'High Amount'
     when sum(total_amount) BETWEEN 50000 and 20000 then 'middle Amount'
     else 'low Amount'
    end as segmrnt
 from orders
 group by customer_id;
 ---------------------------------------------------------
PRODUCT ANALYSIS : Most Profitable Products:-
----------------------------------------------------------
select p.product_name,
		sum((p.selling_price - p.cost_price)* o.quantity) as profit
   from orders o
   join products p 
   on o.product_id = p.product_id
   GROUP by p.product_name
   order by profit DESC
   limit 10;
----------------------------------------------------------
Lowest Performing Products : 
----------------------------------------------------------
select p.product_name,
	sum(o.total_amount) as profit
   from orders o
   join products p 
   on o.product_id = p.product_id
   GROUP by p.product_name
   order by profit asc
   limit 10;	