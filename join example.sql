select * from sales;

select * from product;

select * from customer;


-- join example

-- sales and product table join


select * from sales as s
inner join   product as p
on s.product_id = p.product_id
where category= 'Furniture' and qty=3;

-- subquery example
select * from sales where product_id in(select product_id from product where category='Furniture') and qty=3;

select order_id,order_date, ship_date,qty  from sales as s
left join   product as p
on s.product_id = p.product_id
where sales >1000 and ship_mode='Second Class';

-- subquery example
select order_id,order_date, ship_date,qty from sales where product_id in (select product_id from product where sales >1000) and ship_mode='Second Class';

select * from sales as s
right join   product as p
on s.product_id = p.product_id
order by profit DESC
limit 1000; 

-- subquery example
select * from sales where product_id in (select product_id from product) order by profit DESC limit 1000;


select * from sales as s
full join   product as p
on s.product_id = p.product_id
where category= 'Technology' and sales >5000;
-- subquery example
select * from sales where product_id in (select product_id from product where category='Technology') and sales >5000;
 


-- sales and customer table join

select * from sales as s
inner join   customer as c
on s.cust_id = c.cust_id
where state= 'California'  
order by id;
-- subquery example
select * from sales where cust_id in (select cust_id from customer where state='California') 

select * from sales as s
left join   customer as c
on s.cust_id = c.cust_id
where state= 'Texas' and sales >500  
order by id;
-- subquery example
select * from sales where cust_id in (select cust_id from customer where state='Texas') and sales >500 order by id;


select * from sales as s
right join   customer as c
on s.cust_id = c.cust_id
where state= 'Washington' and profit >300
order by id;
-- subquery example
select * from sales where cust_id in (select cust_id from customer where state='Washington') and profit >300 order by id;


select  order_id,order_date, ship_date,qty from sales as s
full join   customer as c  
on s.cust_id = c.cust_id
where state= 'Florida' and sales >1000;
-- subquery example
select  order_id,order_date, ship_date,qty from sales where cust_id in (select cust_id from customer where state='Florida') and sales >1000;


-- agregate function with join


select sum(sales), ship_mode from sales as s
inner join   product as p
on s.product_id = p.product_id
group by ship_mode
order by sum(sales) DESC;
-- subquery example
select sum(sales), ship_mode from sales where product_id in (select product_id from product) group by ship_mode order by sum(sales) DESC;


select avg(profit), ship_mode from sales as s
inner join   product as p  
on s.product_id = p.product_id
group by ship_mode;
-- subquery example
select avg(profit),ship_mode from sales where product_id in (select product_id from product) group by ship_mode ;

 select * from sales

select count(order_id), ship_mode from sales as s
inner join   product as p  
on s.product_id = p.product_id
group by ship_mode
having count(order_id)>100;
-- subquery example
select count(order_id), ship_mode from sales where product_id in (select product_id from product) group by ship_mode having count(order_id)>100;



select count(order_id), country from sales as s
inner join   customer as c  
on s.cust_id = c.cust_id
group by country;
-- subquery example
select count(order_id), country from sales where cust_id in (select cust_id from customer) group by country;



select max(sales), state from sales as s
inner join   customer as c
on s.cust_id = c.cust_id
group by state
having max(sales)>5000
order by max(sales) DESC;


select min(profit), state from sales as s
inner join   customer as c
on s.cust_id = c.cust_id
group by state
having min(profit)>-1000
order by min(profit) DESC;

