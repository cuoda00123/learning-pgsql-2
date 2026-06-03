select *
from orders
order by ship_country;

select *
from orders
where ship_country = 'USA'
   or ship_country = 'France'
order by ship_country;

select orders.ship_country,
       count(*)
from orders
where ship_country = 'USA'
   or ship_country = 'France'
group by orders.ship_country
order by ship_country;

select *
from orders
where ship_country in ('Brazil', 'Mexico', 'Argentina', 'Venezuela')
order by ship_country;

select order_id,
       product_id,
       order_details.unit_price,
       order_details.quantity,
       order_details.discount,
       ((unit_price * quantity) - order_details.discount) as "total_order_amount"
from order_details
order by 6;

select min(order_date) as min_order, max(orders.order_date) as max_order
from orders;

select c.category_name, count(*) as total_products
from products
         join categories c on products.category_id = c.category_id
group by c.category_name
order by 2;

select product_name,
       units_in_stock,
       units_on_order,
       reorder_level
from products
where units_in_stock <= reorder_level;

select orders.freight
from orders
order by freight desc
limit 5;

select orders.ship_country,
       avg(orders.freight)
from orders
where order_date between ('1997-01-01') and ('1997-12-31')
group by ship_country
order by 2 desc
limit 5;


select orders.ship_country,
       avg(orders.freight)
from orders
where
    extract('Y' from order_date) >=
    extract('Y' from (select max(order_date) from orders))
group by ship_country
order by 2 desc
limit 5;

select * from customers
left outer join public.orders o on customers.customer_id = o.customer_id
where
    o.customer_id is null;

select c.customer_id , c.company_name,
    sum((od.unit_price * od.quantity) - discount) as total_amount
from customers c
inner join orders o on c.customer_id = o.customer_id
join order_details od on o.order_id = od.order_id
group by c.customer_id , company_name
order by total_amount desc;

select order_details.order_id , count(*)
from order_details
group by order_details.order_id
order by 2 desc;











